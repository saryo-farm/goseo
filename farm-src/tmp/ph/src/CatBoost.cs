// 사진 뷰어 & 보정 프로그램 1.6 — 「이 사진 저장 / 모든 사진 저장」 개선
//  중지·작업 보고서, 이미 저장한 사진 건너뛰기(이어서 하기), 큰 진행 글씨·남은 시간, 여러 장 동시 보정
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading;
using System.Windows.Forms;
using Themed;

namespace SaryoPhoto
{
    public static class CatBoost
    {
        static Form F;
        static Button btnStop;
        static CheckBox chkSkip;
        static StatusLine status;
        static volatile bool running, stopAsked;
        const BindingFlags BF = BindingFlags.Instance | BindingFlags.NonPublic | BindingFlags.Public;

        // MainForm 은 이 코드에서 직접 보이지 않으므로 이름으로 찾아 씀
        static T Get<T>(string field) where T : class
        {
            var fi = F.GetType().GetField(field, BF);
            return fi == null ? null : fi.GetValue(F) as T;
        }
        static void SetBusy(bool v) { var fi = F.GetType().GetField("busy", BF); if (fi != null) fi.SetValue(F, v); }
        static object Call(string m, params object[] a)
        {
            var mi = F.GetType().GetMethod(m, BF);
            return mi == null ? null : mi.Invoke(F, a);
        }

        static string Dir
        {
            get
            {
                string d = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "SaryoPhoto");
                try { Directory.CreateDirectory(d); } catch { }
                return d;
            }
        }
        static void Log(string where, Exception ex)
        {
            try { File.AppendAllText(Path.Combine(Dir, "boost_error.txt"), DateTime.Now + " " + where + "\r\n" + ex + "\r\n\r\n"); } catch { }
        }
        static string LoadKv(string key)
        {
            try
            {
                string p = Path.Combine(Dir, "boost.txt");
                if (File.Exists(p))
                    foreach (var l in File.ReadAllLines(p, Encoding.UTF8))
                        if (l.StartsWith(key + "=")) return l.Substring(key.Length + 1);
            }
            catch { }
            return null;
        }
        static void SaveKv(string key, string v)
        {
            try
            {
                string p = Path.Combine(Dir, "boost.txt");
                var lines = File.Exists(p) ? File.ReadAllLines(p, Encoding.UTF8).Where(l => !l.StartsWith(key + "=")).ToList() : new List<string>();
                lines.Add(key + "=" + v);
                File.WriteAllLines(p, lines.ToArray(), Encoding.UTF8);
            }
            catch { }
        }

        // MainForm 생성자 끝에서 불림
        public static void Attach(Form f)
        {
            F = f;
            try
            {
                var saveAll = Get<Button>("btnSaveAll");
                var row = saveAll.Parent;
                btnStop = (Button)Call("Btn", "중지", 70, false);
                btnStop.Enabled = false;
                btnStop.Click += (s, e) => AskStop();
                var tip = Get<ToolTip>("tip");
                if (tip != null) tip.SetToolTip(btnStop, "지금 보정하고 있는 사진까지 마치고 멈춥니다.\n멈춘 뒤에 어디까지 했는지 알려 주고 작업 보고서를 남겨요.");
                row.Controls.Add(btnStop);
                row.Controls.SetChildIndex(btnStop, row.Controls.GetChildIndex(saveAll) + 1);

                var lbl = Get<Label>("lblStatus");
                var prog = Get<Control>("prog");
                if (prog != null) prog.Visible = false;
                status = new StatusLine { Margin = new Padding(10, 0, 0, 0), Font = f.Font };
                if (lbl != null)
                {
                    lbl.Visible = false;
                    status.Main = lbl.Text;
                    lbl.TextChanged += (s, e) => { if (!running) { status.Main = lbl.Text; status.Sub = ""; status.Fraction = -1; status.Invalidate(); } };
                }
                row.Controls.Add(status);
                EventHandler fit = (s, e) => FitStatus(row);
                row.Resize += fit; row.Layout += (s, e) => FitStatus(row);
                f.Shown += fit;

                // 이미 저장한 사진 건너뛰기 — 「③ 보정해서 저장할 것」 묶음 끝에
                chkSkip = new CheckBox { Text = "이미 저장한 사진은 건너뛰기 (중지한 작업 이어서 하기)", AutoSize = true, Margin = new Padding(3, 8, 3, 3) };
                if (tip != null) tip.SetToolTip(chkSkip, "[모든 사진 저장]을 할 때, 결과 폴더(_보정컬러 · _보정흑백)에 같은 이름의 파일이 이미 있는 사진은 다시 보정하지 않습니다.\n중지했던 작업을 같은 설정으로 다시 시작하면 남은 사진만 이어서 저장해요.");
                chkSkip.Checked = LoadKv("skipdone") == "1";
                chkSkip.CheckedChanged += (s, e) => SaveKv("skipdone", chkSkip.Checked ? "1" : "0");
                var bw = Get<Control>("trkBw") ?? Get<Control>("chkBw");
                Control group = bw != null ? bw.Parent : null;
                while (group != null && !(group is FlowLayoutPanel && ((FlowLayoutPanel)group).FlowDirection == FlowDirection.TopDown)) group = group.Parent;
                if (group != null) group.Controls.Add(chkSkip);
                else row.Controls.Add(chkSkip);

                f.FormClosing += (s, e) =>
                {
                    if (!running) return;
                    var r = MessageBox.Show(f, "아직 사진을 저장하는 중입니다.\n지금 끄면 하던 사진까지만 저장됩니다. 끌까요?", f.Text, MessageBoxButtons.YesNo, MessageBoxIcon.Question);
                    if (r != DialogResult.Yes) e.Cancel = true; else stopAsked = true;
                };
            }
            catch (Exception ex) { Log("attach", ex); }
        }

        static void FitStatus(Control row)
        {
            if (status == null || status.Parent != row) return;
            var saveAll = Get<Button>("btnSaveAll");
            int h = Math.Max(saveAll != null ? saveAll.Height : 0, status.Font.Height * 2 + 6);
            int w = row.ClientSize.Width - status.Left - status.Margin.Right - 4;
            if (w < 120) w = 120;
            if (status.Width != w || status.Height != h) status.Size = new Size(w, h);
        }

        static void AskStop()
        {
            if (!running || stopAsked) return;
            stopAsked = true;
            btnStop.Enabled = false;
            status.Sub = "멈추는 중… 지금 보정하고 있는 사진까지 마치고 멈춥니다";
            status.Invalidate();
        }

        [StructLayout(LayoutKind.Sequential)]
        class MEMSTAT { public uint dwLength = 64; public uint load; public ulong total, avail, tp, ap, tv, av, ae; }
        [DllImport("kernel32.dll")] static extern bool GlobalMemoryStatusEx([In, Out] MEMSTAT m);
        static long FreeMB()
        {
            try { var m = new MEMSTAT(); if (GlobalMemoryStatusEx(m)) return (long)(m.avail / (1024 * 1024)); } catch { }
            return 2048;
        }

        // 결과 파일이 이미 있는지 (Pipeline.SaveOne 과 같은 이름 규칙: 이름[_쪽].형식, _보정컬러 또는 _보정흑백 폴더)
        static bool AlreadySaved(Photo p, Options o)
        {
            try
            {
                string folder = Path.Combine(Path.GetDirectoryName(p.Path), o.Bw ? "_보정흑백" : "_보정컬러");
                if (!Directory.Exists(folder)) return false;
                string b = Path.GetFileNameWithoutExtension(p.Path), ext = "." + o.Format;
                var one = new FileInfo(Path.Combine(folder, b + ext));
                if (one.Exists && one.Length > 0) return true;
                var first = new FileInfo(Path.Combine(folder, b + "_1" + ext));
                var second = new FileInfo(Path.Combine(folder, b + "_2" + ext));
                return first.Exists && first.Length > 0 && (!o.Split || (second.Exists && second.Length > 0));
            }
            catch { return false; }
        }

        // 원래 SaveRun 대신 불림 ([이 사진 저장] · [모든 사진 저장] 둘 다)
        public static void SaveRun(Form f, List<Photo> targets)
        {
            F = f;
            if (running) return;
            if (targets == null || targets.Count == 0)
            {
                MessageBox.Show(f, "저장할 사진이 없습니다. 사진이나 폴더를 창에 끌어다 놓으세요.", f.Text, MessageBoxButtons.OK, MessageBoxIcon.Information);
                return;
            }
            Options o;
            try { o = (Options)Call("Opt"); }
            catch (Exception ex) { Log("opt", ex); MessageBox.Show(f, "설정을 읽지 못했습니다.\n" + ex.Message, f.Text); return; }
            try { Call("SaveSettings"); } catch { }
            new Job(f, targets.ToList(), o, chkSkip != null && chkSkip.Checked && targets.Count > 1).Start();
        }

        class Job
        {
            readonly Form f;
            readonly List<Photo> todo;
            readonly Options o;
            readonly bool skip;
            readonly Stopwatch sw = new Stopwatch();
            readonly object lk = new object();
            int next, done, files, skipped, failed;
            readonly List<string> errors = new List<string>();
            readonly HashSet<Photo> finished = new HashSet<Photo>();
            System.Windows.Forms.Timer tick;
            string currentName = "";

            public Job(Form f, List<Photo> todo, Options o, bool skip) { this.f = f; this.todo = todo; this.o = o; this.skip = skip; }

            void Ui(Action a) { try { if (f.IsHandleCreated && !f.IsDisposed) f.BeginInvoke(a); } catch { } }
            void Row(Photo p) { Ui(() => { try { Call("UpdateItem", p); } catch { } }); }

            public void Start()
            {
                running = true; stopAsked = false;
                SetBusy(true);
                try { Call("SetEnabled", false); } catch { }
                if (btnStop != null) btnStop.Enabled = todo.Count > 1;
                if (status != null) { status.Main = "보정해서 저장하는 중…"; status.Sub = ""; status.Fraction = 0; status.Invalidate(); }
                sw.Start();
                int workers = Math.Max(1, Math.Min(Math.Min(Environment.ProcessorCount, 4), (int)(FreeMB() / 800)));
                workers = Math.Min(workers, todo.Count);
                int alive = workers;
                for (int w = 0; w < workers; w++)
                {
                    var th = new Thread(() =>
                    {
                        try { Work(); }
                        catch (Exception ex) { Log("worker", ex); }
                        finally { if (Interlocked.Decrement(ref alive) == 0) Ui(Finish); }
                    });
                    th.IsBackground = true; th.Name = "save" + w;
                    th.Start();
                }
                tick = new System.Windows.Forms.Timer { Interval = 300 };
                tick.Tick += (s, e) => Progress();
                tick.Start();
            }

            void Work()
            {
                while (!stopAsked)
                {
                    int i = Interlocked.Increment(ref next) - 1;
                    if (i >= todo.Count) break;
                    var p = todo[i];
                    currentName = Path.GetFileName(p.Path);
                    try
                    {
                        if (skip && AlreadySaved(p, o))
                        {
                            p.State = "✔";
                            Interlocked.Increment(ref skipped);
                        }
                        else
                        {
                            int n = Pipeline.SaveOne(p, o);
                            Interlocked.Add(ref files, n);
                            p.State = "✔";
                        }
                    }
                    catch (Exception ex)
                    {
                        p.State = "오류";
                        Interlocked.Increment(ref failed);
                        lock (lk) errors.Add(Path.GetFileName(p.Path) + ": " + ex.Message);
                    }
                    lock (lk) finished.Add(p);
                    Interlocked.Increment(ref done);
                    Row(p);
                }
            }

            void Progress()
            {
                if (status == null) return;
                int d = done; double secs = sw.Elapsed.TotalSeconds;
                status.Main = string.Format("보정해서 저장하는 중…  {0:N0} / {1:N0}장  ·  {2}", Math.Min(d + 1, todo.Count), todo.Count, currentName);
                status.Fraction = todo.Count > 0 ? d / (double)todo.Count : 0;
                string left = d >= 1 && secs > 3 && d < todo.Count ? "남은 시간 약 " + Human((todo.Count - d) * secs / d) + "  ·  " : "";
                status.Sub = stopAsked ? "멈추는 중… 지금 보정하고 있는 사진까지 마치고 멈춥니다" : left + "지난 시간 " + Human(secs) + (skipped > 0 ? string.Format("  ·  이미 저장돼 있어 건너뛴 사진 {0:N0}장", skipped) : "");
                status.Invalidate();
            }

            static string Human(double s)
            {
                if (s < 60) return Math.Max(1, (int)s) + "초";
                if (s < 3600) return (int)(s / 60) + "분";
                return (int)(s / 3600) + "시간 " + (int)(s % 3600 / 60) + "분";
            }

            void Finish()
            {
                try { tick.Stop(); } catch { }
                sw.Stop();
                running = false;
                SetBusy(false);
                try { Call("SetEnabled", true); } catch { }
                if (btnStop != null) btnStop.Enabled = false;
                bool wasStopped = stopAsked;
                var notDone = todo.Where(p => !finished.Contains(p)).ToList();
                string summary = string.Format("사진 {0:N0}장 → 파일 {1:N0}개{2}{3} · {4}",
                    finished.Count - failed, files,
                    skipped > 0 ? string.Format(" (이미 있던 사진 {0:N0}장은 건너뜀)", skipped) : "",
                    failed > 0 ? ",  실패 " + failed + "장" : "", Human(sw.Elapsed.TotalSeconds));
                var lbl = Get<Label>("lblStatus");
                if (status != null) status.Fraction = -1;
                if (wasStopped)
                {
                    if (status != null)
                    {
                        status.Main = "멈췄습니다: " + summary;
                        status.Sub = "남은 사진 " + notDone.Count + "장 — [이미 저장한 사진은 건너뛰기]를 켜고 [모든 사진 저장]을 다시 누르면 이어서 합니다";
                        status.Invalidate();
                    }
                    string rep = WriteReport(notDone, summary);
                    var sb = new StringBuilder();
                    sb.AppendLine("저장을 멈췄습니다.\n");
                    sb.AppendLine("끝낸 사진: " + finished.Count + "장 / 전체 " + todo.Count + "장");
                    sb.AppendLine("만든 파일: " + files.ToString("N0") + "개");
                    sb.AppendLine("남은 사진: " + notDone.Count + "장");
                    sb.AppendLine("\n이어서 하려면 [이미 저장한 사진은 건너뛰기]를 켜고 [모든 사진 저장]을 다시 누르세요.");
                    if (rep != null) sb.AppendLine("\n작업 보고서를 남겼습니다:\n" + rep);
                    MessageBox.Show(f, sb.ToString(), f.Text, MessageBoxButtons.OK, MessageBoxIcon.Information);
                }
                else
                {
                    try { if (lbl != null) lbl.Text = "저장 완료: " + summary; } catch { }
                    if (status != null)
                    {
                        status.Main = "저장 완료: " + summary;
                        status.Sub = "[결과 폴더 열기]로 _보정컬러 · _보정흑백 폴더를 볼 수 있어요";
                        status.Invalidate();
                    }
                    if (errors.Count > 0)
                        MessageBox.Show(f, "저장하지 못한 사진이 있습니다.\n\n" + string.Join("\n", errors.Take(15).ToArray()) + (errors.Count > 15 ? "\n… 외 " + (errors.Count - 15) + "장" : ""), f.Text, MessageBoxButtons.OK, MessageBoxIcon.Warning);
                }
            }

            string WriteReport(List<Photo> notDone, string summary)
            {
                try
                {
                    string dir = Path.GetDirectoryName(todo[0].Path);
                    string path = Path.Combine(dir, string.Format("_작업보고서_{0:yyyyMMdd_HHmmss}.txt", DateTime.Now));
                    var sb = new StringBuilder();
                    sb.AppendLine("사진 뷰어 & 보정 프로그램 1.6 — 작업 보고서 (중지)");
                    sb.AppendLine("멈춘 때: " + DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"));
                    sb.AppendLine("결과: " + summary);
                    sb.AppendLine("저장 방식: " + (o.Bw ? "흑백 (_보정흑백 폴더)" : "컬러 (_보정컬러 폴더)") + " · " + o.Format);
                    sb.AppendLine();
                    sb.AppendLine("■ 끝낸 사진 (" + finished.Count + "장)");
                    foreach (var p in todo.Where(x => finished.Contains(x))) sb.AppendLine("  " + p.Path + (p.State == "오류" ? "    오류" : ""));
                    sb.AppendLine();
                    sb.AppendLine("■ 남은 사진 (" + notDone.Count + "장)");
                    foreach (var p in notDone) sb.AppendLine("  " + p.Path);
                    if (errors.Count > 0) { sb.AppendLine(); sb.AppendLine("■ 오류"); foreach (var e in errors) sb.AppendLine("  " + e); }
                    sb.AppendLine();
                    sb.AppendLine("이어서 하려면: 같은 사진들을 넣고 [이미 저장한 사진은 건너뛰기]를 켠 뒤 [모든 사진 저장]");
                    File.WriteAllText(path, sb.ToString(), new UTF8Encoding(true));
                    return path;
                }
                catch (Exception ex) { Log("report", ex); return null; }
            }
        }

        // 잘리지 않는 진행 글씨 (위: 굵게, 아래: 작게, 맨 아래: 얇은 막대)
        public class StatusLine : Control
        {
            public string Main = "", Sub = "";
            public double Fraction = -1;
            public StatusLine()
            {
                SetStyle(ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.UserPaint | ControlStyles.ResizeRedraw | ControlStyles.SupportsTransparentBackColor, true);
                BackColor = Color.Transparent;
            }
            protected override void OnPaint(PaintEventArgs e)
            {
                var g = e.Graphics;
                using (var fb = new Font(Font.FontFamily, Font.SizeInPoints * 1.12f, FontStyle.Bold))
                {
                    var fl = TextFormatFlags.Left | TextFormatFlags.VerticalCenter | TextFormatFlags.EndEllipsis | TextFormatFlags.NoPrefix | TextFormatFlags.SingleLine;
                    int barH = Fraction >= 0 ? Math.Max(4, Font.Height / 4) : 0;
                    int h1 = fb.Height, h2 = string.IsNullOrEmpty(Sub) ? 0 : Font.Height;
                    int y = Math.Max(0, (Height - barH - h1 - h2 - (barH > 0 ? 3 : 0)) / 2);
                    TextRenderer.DrawText(g, Main ?? "", fb, new Rectangle(0, y, Width, h1), Th.Text, fl);
                    if (h2 > 0) TextRenderer.DrawText(g, Sub, Font, new Rectangle(0, y + h1, Width, h2), Th.Sub, fl);
                    if (barH > 0)
                    {
                        g.SmoothingMode = SmoothingMode.AntiAlias;
                        var r = new RectangleF(0, y + h1 + h2 + 3, Width - 1, barH);
                        using (var b = new SolidBrush(Th.Line)) g.FillRectangle(b, r);
                        if (Fraction > 0)
                            using (var b = new SolidBrush(Th.Accent)) g.FillRectangle(b, r.X, r.Y, (float)(r.Width * Math.Min(1, Fraction)), r.Height);
                    }
                }
            }
        }
    }
}

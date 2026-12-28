// PDF JPG 변환 프로그램 2.2 — 덧붙인 기능
//  ② 여러 PDF를 JPG로 꺼내기: 중지·작업 보고서, 이미 꺼낸 쪽 건너뛰기(이어서 하기), 큰 진행 글씨·남은 시간, PDF 여러 개 동시 처리
//  ① 보기·고치기: 큰 쪽 번호·파일 이름 띠, 큰 쪽 양옆의 넘기기 화살표, 쪽 그림 줄 숨기기/보이기
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.IO;
using System.Linq;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading;
using System.Windows.Forms;
using Themed;

namespace PdfJpg
{
    public static class SheepBoost
    {
        // =====================================================================
        //  공통
        // =====================================================================
        static MainForm F;
        public static void Attach(MainForm f)
        {
            F = f;
            try { AttachBatch(f); } catch (Exception ex) { Log("batch", ex); }
            try { AttachViewer(f.editor); } catch (Exception ex) { Log("viewer", ex); }
        }

        static string Dir
        {
            get
            {
                string d = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "PdfJpgTool");
                try { Directory.CreateDirectory(d); } catch { }
                return d;
            }
        }
        static void Log(string where, Exception ex)
        {
            try { File.AppendAllText(Path.Combine(Dir, "boost_error.txt"), DateTime.Now + " " + where + "\r\n" + ex + "\r\n\r\n"); } catch { }
        }
        static Dictionary<string, string> LoadKv()
        {
            var d = new Dictionary<string, string>();
            try
            {
                string p = Path.Combine(Dir, "boost.txt");
                if (File.Exists(p))
                    foreach (var l in File.ReadAllLines(p, Encoding.UTF8))
                    {
                        int i = l.IndexOf('=');
                        if (i > 0) d[l.Substring(0, i)] = l.Substring(i + 1);
                    }
            }
            catch { }
            return d;
        }
        static void SaveKv(string k, string v)
        {
            try
            {
                var d = LoadKv(); d[k] = v;
                File.WriteAllLines(Path.Combine(Dir, "boost.txt"), d.Select(x => x.Key + "=" + x.Value).ToArray(), Encoding.UTF8);
            }
            catch { }
        }

        // =====================================================================
        //  ② 여러 PDF를 JPG로 꺼내기
        // =====================================================================
        static RButton btnStop;
        static CheckBox chkSkip;
        static StatusLine status;
        static volatile bool running, stopAsked;

        static void AttachBatch(MainForm f)
        {
            var row = f.btnRun.Parent;
            btnStop = f.Btn("중지", 70);
            btnStop.Enabled = false;
            btnStop.Click += (s, e) => AskStop();
            f.tip.SetToolTip(btnStop, "지금 하고 있는 쪽까지 마치고 멈춥니다.\n멈춘 뒤에 어디까지 했는지 알려 주고 작업 보고서를 남겨요.");
            row.Controls.Add(btnStop);
            row.Controls.SetChildIndex(btnStop, row.Controls.GetChildIndex(f.btnRun) + 1);

            // 작은 진행 막대와 글씨 대신, 잘리지 않는 큰 진행 글씨
            f.prog.Visible = false;
            f.lblStatus.Visible = false;
            status = new StatusLine { Margin = new Padding(10, 0, 0, 0), Font = f.Font };
            status.Main = f.lblStatus.Text;
            f.lblStatus.TextChanged += (s, e) => { if (!running) { status.Main = f.lblStatus.Text; status.Sub = ""; status.Fraction = -1; status.Invalidate(); } };
            row.Controls.Add(status);
            EventHandler fit = (s, e) => FitStatus(row);
            row.Resize += fit; row.Layout += (s, e) => FitStatus(row);
            f.Shown += fit;

            // 이미 꺼낸 쪽 건너뛰기 (기본은 꺼 둠, 고른 것은 기억)
            chkSkip = new CheckBox { Text = "이미 꺼낸 쪽은 건너뛰기 (중지한 작업 이어서 하기)", AutoSize = true, Margin = new Padding(24, 6, 3, 3) };
            f.tip.SetToolTip(chkSkip, "저장할 곳에 같은 이름의 JPG가 이미 있으면 다시 꺼내지 않고 건너뜁니다.\n중지했던 작업을 같은 설정으로 다시 시작하면 남은 쪽만 이어서 꺼내요.");
            string v; chkSkip.Checked = LoadKv().TryGetValue("skipdone", out v) && v == "1";
            chkSkip.CheckedChanged += (s, e) => SaveKv("skipdone", chkSkip.Checked ? "1" : "0");
            var optRow = f.numDigits.Parent;
            optRow.Controls.Add(chkSkip);

            f.FormClosing += (s, e) =>
            {
                if (!running) return;
                var r = MessageBox.Show(f, "아직 JPG로 꺼내는 중입니다.\n지금 끄면 하던 쪽까지만 저장됩니다. 끌까요?", f.Text, MessageBoxButtons.YesNo, MessageBoxIcon.Question);
                if (r != DialogResult.Yes) e.Cancel = true; else stopAsked = true;
            };
        }

        static void FitStatus(Control row)
        {
            if (status == null || status.Parent != row) return;
            int h = Math.Max(F.btnRun.Height, status.Font.Height * 2 + 6);
            int w = row.ClientSize.Width - status.Left - status.Margin.Right - 4;
            if (w < 120) w = 120;
            if (status.Width != w || status.Height != h) status.Size = new Size(w, h);
        }

        static void AskStop()
        {
            if (!running || stopAsked) return;
            stopAsked = true;
            btnStop.Enabled = false;
            status.Sub = "멈추는 중… 지금 하고 있는 쪽까지 마치고 멈춥니다";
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

        // 원래 [JPG로 바꾸기] 대신 불림
        public static void Run(MainForm f)
        {
            if (running) return;
            var todo = f.items.ToList();
            if (todo.Count == 0)
            {
                MessageBox.Show(f, "바꿀 PDF가 없습니다. PDF 파일이나 폴더를 창에 끌어다 놓으세요.", f.Text, MessageBoxButtons.OK, MessageBoxIcon.Information);
                return;
            }
            string root = null;
            if (f.rbChosen.Checked)
            {
                root = f.txtOut.Text.Trim();
                if (root.Length == 0)
                {
                    MessageBox.Show(f, "저장할 폴더를 골라 주세요.", f.Text, MessageBoxButtons.OK, MessageBoxIcon.Information);
                    return;
                }
                try { Directory.CreateDirectory(root); }
                catch (Exception ex)
                {
                    MessageBox.Show(f, "저장할 폴더를 만들 수 없습니다.\n" + ex.Message, f.Text, MessageBoxButtons.OK, MessageBoxIcon.Warning);
                    return;
                }
            }
            try { f.SaveSettings(); } catch { }
            var o = new Options { Quality = (int)f.numQuality.Value, Digits = (int)f.numDigits.Value, Start = (int)f.numStart.Value, OutRoot = root };
            new Job(f, todo, o, chkSkip != null && chkSkip.Checked, root).Start();
        }

        class Job
        {
            readonly MainForm f;
            readonly List<PdfItem> todo;
            readonly Options o;
            readonly bool skip;
            readonly string root;
            readonly Stopwatch sw = new Stopwatch();
            int next, filesDone, pagesDone, totalPages, saved, lossless, resaved, skippedPages, failedPages, existing, failedFiles, unknownPages;
            readonly object lk = new object();
            readonly HashSet<PdfItem> finished = new HashSet<PdfItem>();
            readonly HashSet<PdfItem> partial = new HashSet<PdfItem>();
            readonly Dictionary<PdfItem, int> counted = new Dictionary<PdfItem, int>();
            System.Windows.Forms.Timer tick;

            public Job(MainForm f, List<PdfItem> todo, Options o, bool skip, string root)
            { this.f = f; this.todo = todo; this.o = o; this.skip = skip; this.root = root; }

            public void Start()
            {
                running = true; stopAsked = false;
                f.busy = true;
                f.btnRun.Enabled = false;
                btnStop.Enabled = true;
                foreach (var it in todo) { int pg = it.Pages; counted[it] = pg > 0 ? pg : 0; if (pg > 0) totalPages += pg; else unknownPages++; it.State = "기다리는 중"; SafeRow(it); }
                status.Main = "JPG로 꺼내는 중…"; status.Sub = ""; status.Fraction = 0; status.Invalidate();
                sw.Start();
                int workers = Math.Max(1, Math.Min(Math.Min(Environment.ProcessorCount, 4), (int)(FreeMB() / 700)));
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
                    th.IsBackground = true; th.Name = "jpg" + w;
                    th.Start();
                }
                tick = new System.Windows.Forms.Timer { Interval = 300 };
                tick.Tick += (s, e) => Progress();
                tick.Start();
            }

            void Ui(Action a)
            {
                try { if (f.IsHandleCreated && !f.IsDisposed) f.BeginInvoke(a); } catch { }
            }
            void SafeRow(PdfItem it)
            {
                try { if (f.InvokeRequired) Ui(() => f.UpdateRow(it)); else f.UpdateRow(it); } catch { }
            }

            void Work()
            {
                while (!stopAsked)
                {
                    int i = Interlocked.Increment(ref next) - 1;
                    if (i >= todo.Count) break;
                    DoItem(todo[i]);
                }
            }

            void DoItem(PdfItem it)
            {
                it.State = "바꾸는 중…"; SafeRow(it);
                var res = new List<PageResult>();
                bool stopped = false;
                try
                {
                    // 이어서 하기: 쪽 수를 이미 알고 모든 쪽 JPG가 있으면 PDF를 열지 않고 건너뜀
                    if (skip && it.Pages > 0)
                    {
                        string nm0 = Path.GetFileNameWithoutExtension(it.Path);
                        string od0 = Path.Combine(o.OutRoot ?? Path.GetDirectoryName(it.Path), nm0);
                        string fmt0 = new string('0', o.Digits);
                        bool all = Directory.Exists(od0);
                        for (int i = 0; all && i < it.Pages; i++)
                        {
                            var fi = new FileInfo(Path.Combine(od0, nm0 + "_" + (o.Start + i).ToString(fmt0) + ".jpg"));
                            all = fi.Exists && fi.Length > 0;
                        }
                        if (all)
                        {
                            for (int i = 0; i < it.Pages; i++)
                                res.Add(new PageResult { Index = i, File = nm0 + "_" + (o.Start + i).ToString(fmt0) + ".jpg", Ok = true, Lossless = true, Note = "이미 있어서 건너뜀 (이어서 하기)" });
                            it.OutDir = od0; it.Results = res;
                            Interlocked.Add(ref existing, it.Pages);
                            Interlocked.Add(ref pagesDone, it.Pages);
                            lock (lk)
                            {
                                int c0 = counted[it];
                                if (c0 > 0) totalPages -= c0; else unknownPages--;
                                totalPages += it.Pages; counted[it] = it.Pages;
                                finished.Add(it);
                            }
                            it.State = "✔ " + it.Pages + "쪽 저장 (이미 있음 " + it.Pages + ")";
                            Interlocked.Increment(ref filesDone);
                            SafeRow(it);
                            return;
                        }
                    }
                    var doc = new PdfDoc(Extractor.ReadAll(it.Path));
                    if (doc.Encrypted) throw new Exception("암호가 걸린 PDF는 열 수 없습니다.");
                    var pages = doc.Pages();
                    string name = Path.GetFileNameWithoutExtension(it.Path);
                    string od = Path.Combine(o.OutRoot ?? Path.GetDirectoryName(it.Path), name);
                    Directory.CreateDirectory(od);
                    it.OutDir = od;
                    lock (lk)
                    {
                        int c = counted[it];
                        if (c > 0) totalPages -= c; else unknownPages--;
                        totalPages += pages.Count; counted[it] = pages.Count;
                    }
                    it.Pages = pages.Count;
                    string fmt = new string('0', o.Digits);
                    for (int i = 0; i < pages.Count; i++)
                    {
                        if (stopAsked) { stopped = true; break; }
                        var r = new PageResult { Index = i, File = name + "_" + (o.Start + i).ToString(fmt) + ".jpg" };
                        string p = Path.Combine(od, r.File);
                        bool had = false;
                        if (skip)
                        {
                            try { had = File.Exists(p) && new FileInfo(p).Length > 0; } catch { }
                        }
                        if (had)
                        {
                            r.Ok = true; r.Lossless = true; r.Note = "이미 있어서 건너뜀 (이어서 하기)";
                            Interlocked.Increment(ref existing);
                        }
                        else
                        {
                            try { Extractor.DoPage(doc, pages[i], p, o, r); }
                            catch (Exception ex) { r.Ok = false; r.Note = "실패: " + ex.Message; }
                            try { if (!r.Ok && !r.Skipped && File.Exists(p) && new FileInfo(p).Length == 0) File.Delete(p); } catch { }
                        }
                        res.Add(r);
                        Interlocked.Increment(ref pagesDone);
                    }
                    it.Results = res;
                    int L = res.Count(r => r.Ok && r.Lossless && !(r.Note ?? "").StartsWith("이미 있어서"));
                    int E = res.Count(r => (r.Note ?? "").StartsWith("이미 있어서"));
                    int R = res.Count(r => r.Ok && !r.Lossless);
                    int S = res.Count(r => r.Skipped);
                    int X = res.Count(r => !r.Ok && !r.Skipped);
                    lock (lk) { saved += L + R; lossless += L; resaved += R; skippedPages += S; failedPages += X; }
                    var parts = new List<string>();
                    if (L > 0) parts.Add("원본 그대로 " + L);
                    if (R > 0) parts.Add("다시 저장 " + R);
                    if (E > 0) parts.Add("이미 있음 " + E);
                    if (S > 0) parts.Add("건너뜀 " + S);
                    if (X > 0) parts.Add("실패 " + X);
                    if (stopped && res.Count == 0) { it.State = "⏸ 아직 안 함"; }
                    else if (stopped)
                    {
                        it.State = "⏸ 멈춤: " + res.Count + " / " + pages.Count + "쪽까지 (" + string.Join(", ", parts) + ")";
                        lock (lk) partial.Add(it);
                    }
                    else
                    {
                        it.State = (S + X == 0 ? "✔ " : "△ ") + (L + R + E) + "쪽 저장 (" + string.Join(", ", parts) + ")";
                        lock (lk) finished.Add(it);
                    }
                }
                catch (Exception ex)
                {
                    it.Results = res;
                    it.State = "✖ " + ex.Message;
                    lock (lk) { failedFiles++; finished.Add(it); }
                }
                if (!stopped) Interlocked.Increment(ref filesDone);
                SafeRow(it);
            }

            void Progress()
            {
                int pd = pagesDone, tp = totalPages, fd = filesDone;
                double secs = sw.Elapsed.TotalSeconds;
                status.Main = string.Format("JPG로 꺼내는 중…  PDF {0:N0} / {1:N0}  ·  {2:N0}쪽 처리", Math.Min(fd + 1, todo.Count), todo.Count, pd);
                string left = "";
                if (unknownPages == 0 && tp > 0 && pd >= 3 && secs > 3)
                {
                    double rest = (tp - pd) * secs / pd;
                    left = "남은 시간 약 " + Human(rest);
                    status.Fraction = Math.Min(1.0, pd / (double)tp);
                }
                else
                {
                    status.Fraction = todo.Count > 0 ? fd / (double)todo.Count : 0;
                    if (fd >= 1 && secs > 3) left = "남은 시간 약 " + Human((todo.Count - fd) * secs / fd);
                }
                if (stopAsked) status.Sub = "멈추는 중… 지금 하고 있는 쪽까지 마치고 멈춥니다";
                else status.Sub = (left.Length > 0 ? left + "  ·  " : "") + "지난 시간 " + Human(secs) + (tp > 0 && unknownPages == 0 ? string.Format("  ·  전체 {0:N0}쪽", tp) : "");
                status.Invalidate();
            }

            static string Human(double s)
            {
                if (s < 60) return Math.Max(1, (int)s) + "초";
                if (s < 3600) return (int)(s / 60) + "분" + ((int)s % 60 >= 30 && s < 600 ? " 30초" : "");
                return (int)(s / 3600) + "시간 " + (int)(s % 3600 / 60) + "분";
            }

            void Finish()
            {
                try { tick.Stop(); } catch { }
                sw.Stop();
                running = false;
                f.busy = false;
                f.btnRun.Enabled = true;
                btnStop.Enabled = false;
                bool wasStopped = stopAsked;
                var notDone = todo.Where(it => !finished.Contains(it)).ToList();
                foreach (var it in notDone)
                    if (!partial.Contains(it)) { it.State = "⏸ 아직 안 함"; try { f.UpdateRow(it); } catch { } }
                string summary = string.Format("PDF {0}개 → JPG {1:N0}장 ({2}{3}{4}{5}{6}) · {7}",
                    finished.Count, saved + existing, lossless > 0 || existing == 0 ? "원본 그대로 " + lossless.ToString("N0") : "",
                    resaved > 0 ? ", 다시 저장 " + resaved.ToString("N0") : "",
                    existing > 0 ? (lossless > 0 ? ", " : "") + "이미 있던 쪽 " + existing.ToString("N0") : "",
                    skippedPages + failedPages > 0 ? ", 건너뛰거나 못 한 쪽 " + (skippedPages + failedPages).ToString("N0") : "",
                    failedFiles > 0 ? ", 문제 있는 PDF " + failedFiles : "",
                    Human(sw.Elapsed.TotalSeconds));
                status.Fraction = -1;
                if (wasStopped)
                {
                    status.Main = "멈췄습니다: " + summary;
                    status.Sub = "남은 PDF " + notDone.Count + "개 — [이미 꺼낸 쪽은 건너뛰기]를 켜고 다시 시작하면 이어서 합니다";
                    status.Invalidate();
                    string rep = WriteReport(notDone, summary);
                    var sb = new StringBuilder();
                    sb.AppendLine("작업을 멈췄습니다.\n");
                    sb.AppendLine("끝낸 PDF: " + finished.Count + "개 / 전체 " + todo.Count + "개");
                    sb.AppendLine("꺼낸 JPG: " + (saved + existing).ToString("N0") + "장");
                    sb.AppendLine("남은 PDF: " + notDone.Count + "개" + (partial.Count > 0 ? " (그중 " + partial.Count + "개는 중간까지 함)" : ""));
                    sb.AppendLine("\n이어서 하려면 [이미 꺼낸 쪽은 건너뛰기]를 켜고 [JPG로 바꾸기]를 다시 누르세요.");
                    if (rep != null) sb.AppendLine("\n작업 보고서를 남겼습니다:\n" + rep);
                    MessageBox.Show(f, sb.ToString(), f.Text, MessageBoxButtons.OK, MessageBoxIcon.Information);
                }
                else
                {
                    try { f.lblStatus.Text = "완료: " + summary; } catch { }
                    status.Main = "완료: " + summary;
                    status.Sub = "목록의 줄을 두 번 누르면 쪽마다 어떻게 저장됐는지 볼 수 있어요";
                    status.Invalidate();
                    if (skippedPages + failedPages + failedFiles > 0)
                        MessageBox.Show(f, "일부 쪽을 저장하지 못했거나 건너뛰었습니다.\n목록에서 주황·빨간 줄을 두 번 누르면 쪽마다 이유를 볼 수 있습니다.", f.Text, MessageBoxButtons.OK, MessageBoxIcon.Information);
                }
            }

            string WriteReport(List<PdfItem> notDone, string summary)
            {
                try
                {
                    string dir = root ?? Path.GetDirectoryName(todo[0].Path);
                    string path = Path.Combine(dir, string.Format("_작업보고서_{0:yyyyMMdd_HHmmss}.txt", DateTime.Now));
                    var sb = new StringBuilder();
                    sb.AppendLine("PDF JPG 변환 프로그램 2.2 — 작업 보고서 (중지)");
                    sb.AppendLine("멈춘 때: " + DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"));
                    sb.AppendLine("결과: " + summary);
                    sb.AppendLine("저장 위치: " + (root ?? "PDF가 있는 곳에 PDF 이름 폴더"));
                    sb.AppendLine();
                    sb.AppendLine("■ 끝낸 PDF (" + finished.Count + "개)");
                    foreach (var it in todo.Where(x => finished.Contains(x))) sb.AppendLine("  " + it.Path + "    " + it.State);
                    sb.AppendLine();
                    sb.AppendLine("■ 남은 PDF (" + notDone.Count + "개)");
                    foreach (var it in notDone) sb.AppendLine("  " + it.Path + "    " + it.State);
                    sb.AppendLine();
                    sb.AppendLine("이어서 하려면: 같은 PDF들을 넣고 [이미 꺼낸 쪽은 건너뛰기]를 켠 뒤 [JPG로 바꾸기]");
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
                g.TextRenderingHint = System.Drawing.Text.TextRenderingHint.ClearTypeGridFit;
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

        // =====================================================================
        //  ① 보기·고치기
        // =====================================================================
        static EditorPanel E;
        static NameBar nameBar;
        static RButton btnStrip;
        static float stripWidth = -1;
        static int hover;   // -1 왼쪽, 1 오른쪽, 0 없음

        static void AttachViewer(EditorPanel ed)
        {
            E = ed;
            // 큰 쪽 번호·파일 이름 띠 — 큰 쪽(view) 바로 위
            var host = ed.view.Parent;
            nameBar = new NameBar { Dock = DockStyle.Top, Font = ed.Font };
            nameBar.Height = (int)(new Font(ed.Font.FontFamily, ed.Font.SizeInPoints * 1.55f, FontStyle.Bold).Height * 1.55f);
            host.Controls.Add(nameBar);
            nameBar.SendToBack();
            nameBar.Prev += () => ed.Step(-1);
            nameBar.Next += () => ed.Step(1);
            ed.lblInfo.TextChanged += (s, e) => RefreshName();
            RefreshName();

            // 쪽 그림 줄 숨기기/보이기
            btnStrip = ed.Btn("쪽 그림 줄 숨기기", 130, "왼쪽 쪽 그림 줄을 숨겨서 큰 쪽을 더 크게 봅니다.\n(쪽 고르기·순서 바꾸기는 쪽 그림 줄에서 해요)");
            btnStrip.Click += (s, e) => ToggleStrip();
            var bar = ed.bUndo.Parent;
            bar.Controls.Add(btnStrip);
            ed.view.MouseLeave += (s, e) => { if (hover != 0) { hover = 0; ed.view.Invalidate(); } };
        }

        static void ToggleStrip()
        {
            var t = E.strip.Parent as TableLayoutPanel;
            bool show = !E.strip.Visible;
            E.strip.Visible = show;
            if (t != null && t.ColumnStyles.Count > 0)
            {
                var cs = t.ColumnStyles[0];
                if (!show) { stripWidth = cs.Width; cs.Width = 0; }
                else if (stripWidth >= 0) cs.Width = stripWidth;
            }
            btnStrip.Text = show ? "쪽 그림 줄 숨기기" : "쪽 그림 줄 보이기";
            E.view.Invalidate();
        }

        static void RefreshName()
        {
            if (nameBar == null) return;
            var p = E.Current;
            if (p == null || E.Pages.Count == 0) { nameBar.Count = ""; nameBar.Name2 = "PDF나 사진을 열면 여기에 쪽 번호와 파일 이름이 크게 나와요"; nameBar.CanPrev = nameBar.CanNext = false; }
            else
            {
                int i = E.Pages.IndexOf(p);
                nameBar.Count = (i + 1) + " / " + E.Pages.Count + "쪽";
                string nm = p.S != null ? (p.S.Name ?? Path.GetFileName(p.S.Path)) : "";
                int srcPages = p.S != null && p.S.Pages != null ? p.S.Pages.Count : (p.S != null ? Math.Max(1, p.S.Frames) : 1);
                nameBar.Name2 = nm + (srcPages > 1 ? "  (" + (p.Index + 1) + "쪽째)" : "");
                nameBar.CanPrev = i > 0; nameBar.CanNext = i < E.Pages.Count - 1;
            }
            nameBar.Invalidate();
        }

        public class NameBar : Control
        {
            public string Count = "", Name2 = "";
            public bool CanPrev, CanNext;
            public event Action Prev, Next;
            Rectangle rp, rn; int hot;
            public NameBar()
            {
                SetStyle(ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.UserPaint | ControlStyles.ResizeRedraw, true);
                Cursor = Cursors.Default;
            }
            protected override void OnPaint(PaintEventArgs e)
            {
                var g = e.Graphics;
                g.Clear(Th.Panel);
                g.SmoothingMode = SmoothingMode.AntiAlias;
                using (var pen = new Pen(Th.Line)) g.DrawLine(pen, 0, Height - 1, Width, Height - 1);
                int bw = Height - 8;
                rp = new Rectangle(6, 4, bw, bw);
                rn = new Rectangle(Width - 6 - bw, 4, bw, bw);
                DrawBtn(g, rp, -1, CanPrev, hot == -1);
                DrawBtn(g, rn, 1, CanNext, hot == 1);
                using (var fb = new Font(Font.FontFamily, Font.SizeInPoints * 1.55f, FontStyle.Bold))
                using (var fn = new Font(Font.FontFamily, Font.SizeInPoints * 1.3f, FontStyle.Regular))
                {
                    var fl = TextFormatFlags.Left | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPrefix | TextFormatFlags.SingleLine;
                    int x = rp.Right + 12;
                    int cw = string.IsNullOrEmpty(Count) ? 0 : TextRenderer.MeasureText(g, Count, fb, new Size(9999, Height), fl).Width;
                    if (cw > 0) TextRenderer.DrawText(g, Count, fb, new Rectangle(x, 0, cw, Height), Th.AccentDark, fl);
                    x += cw + (cw > 0 ? 14 : 0);
                    TextRenderer.DrawText(g, Name2, cw > 0 ? fn : Font, new Rectangle(x, 0, Math.Max(10, rn.Left - 10 - x), Height), cw > 0 ? Th.Text : Th.Sub, fl | TextFormatFlags.EndEllipsis);
                }
            }
            static void DrawBtn(Graphics g, Rectangle r, int dir, bool on, bool hot)
            {
                using (var b = new SolidBrush(!on ? Color.FromArgb(240, 238, 234) : hot ? Th.AccentLight : Color.White)) g.FillEllipse(b, r);
                using (var p = new Pen(on ? Th.Line : Color.FromArgb(230, 228, 224), 1.2f)) g.DrawEllipse(p, r);
                Chevron(g, r, dir, on ? Th.AccentDark : Color.FromArgb(200, 196, 190), Math.Max(2f, r.Height / 11f));
            }
            protected override void OnMouseMove(MouseEventArgs e)
            {
                int h = rp.Contains(e.Location) && CanPrev ? -1 : rn.Contains(e.Location) && CanNext ? 1 : 0;
                if (h != hot) { hot = h; Cursor = h != 0 ? Cursors.Hand : Cursors.Default; Invalidate(); }
            }
            protected override void OnMouseLeave(EventArgs e) { if (hot != 0) { hot = 0; Invalidate(); } }
            protected override void OnMouseDown(MouseEventArgs e)
            {
                if (e.Button != MouseButtons.Left) return;
                if (rp.Contains(e.Location) && CanPrev && Prev != null) Prev();
                else if (rn.Contains(e.Location) && CanNext && Next != null) Next();
            }
        }

        static void Chevron(Graphics g, RectangleF r, int dir, Color c, float w)
        {
            float cx = r.X + r.Width / 2 + dir * r.Width * 0.04f, cy = r.Y + r.Height / 2, s = r.Height * 0.2f;
            using (var p = new Pen(c, w) { StartCap = LineCap.Round, EndCap = LineCap.Round, LineJoin = LineJoin.Round })
                g.DrawLines(p, new[] { new PointF(cx - dir * s * 0.55f, cy - s), new PointF(cx + dir * s * 0.55f, cy), new PointF(cx - dir * s * 0.55f, cy + s) });
        }

        // 큰 쪽 위의 넘기기 화살표 (PageView.OnPaint 끝에서 불림)
        static RectangleF Arrow(PageView v, int dir)
        {
            float d = Math.Max(44, Math.Min(64, v.Font.Height * 3.3f));
            float y = v.ClientSize.Height / 2f - d / 2;
            return dir < 0 ? new RectangleF(10, y, d, d) : new RectangleF(v.ClientSize.Width - 10 - d, y, d, d);
        }
        static bool Active(PageView v)
        {
            return E != null && v.ed == E && !v.CropMode && E.Pages.Count > 1 && E.Current != null;
        }
        public static void PaintOverlay(PageView v, PaintEventArgs e)
        {
            try
            {
                if (!Active(v)) return;
                int i = E.Pages.IndexOf(E.Current);
                var g = e.Graphics;
                g.SmoothingMode = SmoothingMode.AntiAlias;
                for (int dir = -1; dir <= 1; dir += 2)
                {
                    if (dir < 0 && i <= 0) continue;
                    if (dir > 0 && i >= E.Pages.Count - 1) continue;
                    var r = Arrow(v, dir);
                    bool h = hover == dir;
                    using (var b = new SolidBrush(Color.FromArgb(h ? 235 : 150, 255, 255, 255))) g.FillEllipse(b, r);
                    using (var p = new Pen(Color.FromArgb(h ? 200 : 110, 120, 100, 80), 1.3f)) g.DrawEllipse(p, r);
                    Chevron(g, r, dir, Color.FromArgb(h ? 255 : 190, Th.AccentDark), Math.Max(3f, r.Height / 10f));
                }
            }
            catch { }
        }
        static int HitArrow(PageView v, Point pt)
        {
            if (!Active(v)) return 0;
            int i = E.Pages.IndexOf(E.Current);
            if (i > 0 && Arrow(v, -1).Contains(pt)) return -1;
            if (i < E.Pages.Count - 1 && Arrow(v, 1).Contains(pt)) return 1;
            return 0;
        }
        // PageView.OnMouseDown / OnMouseDoubleClick 맨 앞에서 불림. true 면 원래 동작을 하지 않음
        public static bool OverlayDown(PageView v, MouseEventArgs e)
        {
            try
            {
                if (e.Button != MouseButtons.Left) return false;
                int h = HitArrow(v, e.Location);
                if (h == 0) return false;
                if (e.Clicks <= 1) E.Step(h);
                return true;
            }
            catch { return false; }
        }
        public static bool OverlayDouble(PageView v, MouseEventArgs e)
        {
            try { return e.Button == MouseButtons.Left && HitArrow(v, e.Location) != 0; } catch { return false; }
        }
        // PageView.OnMouseMove 맨 앞에서 불림
        public static void OverlayMove(PageView v, MouseEventArgs e)
        {
            try
            {
                int h = e.Button == MouseButtons.None ? HitArrow(v, e.Location) : 0;
                if (h != hover) { hover = h; v.Invalidate(); }
                if (h != 0) v.Cursor = Cursors.Hand;
            }
            catch { }
        }
    }
}

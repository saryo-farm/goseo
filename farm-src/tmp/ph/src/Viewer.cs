using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Threading;
using System.Threading.Tasks;
using System.Windows.Forms;
using Themed;

namespace SaryoPhoto
{
    // ================================================================ 사진 보기 (1.5: 큰 화면 · 양쪽 화살표 · 휠로 넘기기 · 큰 파일 이름)
    public class ViewerPanel : UserControl, IMessageFilter
    {
        public Action<string> SendToCorrect;      // "이 사진 보정하기"
        public Action<bool> FullScreenChanged;    // 전체 화면 켜기·끄기
        public Func<List<string>> CorrectList;    // 보정 목록의 사진들
        public string LastDir = "";

        readonly List<string> files = new List<string>();
        int idx = -1;
        int viewRot;                  // 보기만 돌림 (파일은 그대로)
        bool compare, full;
        static bool showThumbs = false;   // 아래 작은 그림 줄 (기본: 숨김 → 사진을 크게)

        readonly float k = 1f;        // 화면 배율
        TableLayoutPanel main;
        FlowLayoutPanel bar;
        NameBar name;
        ImgView view;
        ThumbBar thumbs;
        RButton bCompare, bThumbs;
        Panel emptyHint;
        ToolTip tip = new ToolTip { AutoPopDelay = 15000 };

        // 큰 그림 캐시 (지금 사진과 앞뒤 사진)
        readonly Dictionary<string, Bitmap> cache = new Dictionary<string, Bitmap>(StringComparer.OrdinalIgnoreCase);
        readonly List<string> cacheOrder = new List<string>();
        int loadGen;
        const int MaxSide = 7000;

        public ViewerPanel()
        {
            BackColor = Th.Bg;
            k = ScreenScale();

            main = new TableLayoutPanel { Dock = DockStyle.Fill, RowCount = 4, Margin = new Padding(0), Padding = new Padding(0) };
            main.RowStyles.Add(new RowStyle(SizeType.Absolute, S(42)));
            main.RowStyles.Add(new RowStyle(SizeType.Absolute, S(64)));
            main.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
            main.RowStyles.Add(new RowStyle(SizeType.Absolute, showThumbs ? S(150) : 0));
            Controls.Add(main);

            bar = new FlowLayoutPanel { Dock = DockStyle.Fill, WrapContents = false, Margin = new Padding(0), Padding = new Padding(0, S(3), 0, 0) };
            var bOpen = B("열기…", 66, "사진 파일이나 폴더를 엽니다. 사진 하나를 열면 같은 폴더의 사진을 차례로 넘겨 볼 수 있습니다.\n창에 끌어다 놓아도 됩니다."); bOpen.Click += (s, e) => OpenDialog();
            var bFolder = B("폴더…", 60, "폴더 안의 사진을 모두 봅니다"); bFolder.Click += (s, e) => OpenFolderDialog();
            var bList = B("보정 목록", 78, "① 보정하기 목록에 넣은 사진들을 봅니다"); bList.Click += (s, e) => { var l = CorrectList != null ? CorrectList() : null; if (l != null && l.Count > 0) SetFiles(l, l[0]); };
            var bOut = B("결과 폴더", 78, "지금 사진 옆의 _보정컬러 · _보정흑백 폴더를 봅니다"); bOut.Click += (s, e) => OpenResults();
            var sp2 = Gap();
            var bFit = B("맞춤", 50, "창에 맞춰 보기 (0)"); bFit.Click += (s, e) => view.Fit();
            var b100 = B("100%", 54, "실제 크기 (1) · 사진을 두 번 눌러도 됩니다"); b100.Click += (s, e) => view.Actual();
            var bOutZ = B("−", 34, "작게 (−, Ctrl+휠)"); bOutZ.Click += (s, e) => view.ZoomBy(0.8f);
            var bInZ = B("+", 34, "크게 (+, Ctrl+휠)"); bInZ.Click += (s, e) => view.ZoomBy(1.25f);
            var sp3 = Gap();
            var bL = B("↺", 36, "왼쪽으로 돌려 보기 (파일은 바뀌지 않음)"); bL.Click += (s, e) => { viewRot = (viewRot + 3) % 4; Display(); };
            var bR = B("↻", 36, "오른쪽으로 돌려 보기 (파일은 바뀌지 않음)"); bR.Click += (s, e) => { viewRot = (viewRot + 1) % 4; Display(); };
            var sp4 = Gap();
            bCompare = B("보정 전·후 나란히", 128, "원본과 _보정컬러 · _보정흑백 결과를 나란히 놓고 같이 확대해 봅니다 (C)"); bCompare.Click += (s, e) => { compare = !compare; bCompare.Kind = compare ? RButton.Kinds.Primary : RButton.Kinds.Normal; bCompare.Invalidate(); Display(); };
            var bFull = B("전체 화면", 78, "전체 화면 (F11 · Enter, 나올 때 Esc)"); bFull.Click += (s, e) => ToggleFull();
            bThumbs = B("작은 그림 줄", 98, "아래에 작은 그림(미리보기) 줄을 보이거나 숨깁니다 (T)\n숨기면 사진을 더 크게 볼 수 있어요"); bThumbs.Click += (s, e) => SetThumbs(!showThumbs);
            var sp5 = Gap();
            var bFix = B("이 사진 보정하기", 122, "① 보정하기 목록에 넣고 그 화면으로 갑니다"); bFix.Kind = RButton.Kinds.Soft;
            bFix.Click += (s, e) => { if (idx >= 0 && SendToCorrect != null) SendToCorrect(files[idx]); };
            var bExp = B("탐색기", 62, "탐색기에서 이 사진을 보여 줍니다"); bExp.Click += (s, e) => { if (idx >= 0) try { Process.Start("explorer.exe", "/select,\"" + files[idx] + "\""); } catch { } };
            bar.Controls.AddRange(new Control[] { bOpen, bFolder, bList, bOut, sp2, bFit, b100, bOutZ, bInZ, sp3, bL, bR, sp4, bCompare, bFull, bThumbs, sp5, bFix, bExp });
            main.Controls.Add(bar, 0, 0);

            name = new NameBar { Dock = DockStyle.Fill, Margin = new Padding(0, S(2), 0, S(2)) };
            name.Nav = d => Go(idx + d);
            main.Controls.Add(name, 0, 1);

            var host = new Panel { Dock = DockStyle.Fill, Margin = new Padding(0, 0, 0, S(4)) };
            view = new ImgView { Dock = DockStyle.Fill };
            view.Nav = d => Go(idx + d);
            emptyHint = new ViewHint { Dock = DockStyle.Fill };
            emptyHint.Click += (s, e) => OpenDialog();
            host.Controls.Add(view); host.Controls.Add(emptyHint);
            main.Controls.Add(host, 0, 2);

            thumbs = new ThumbBar(this) { Dock = DockStyle.Fill, Margin = new Padding(0), Visible = showThumbs };
            main.Controls.Add(thumbs, 0, 3);
            bThumbs.Kind = showThumbs ? RButton.Kinds.Primary : RButton.Kinds.Normal;
            UpdateUi();
            // 휠은 마우스가 사진 위에 있기만 하면 (따로 누르지 않아도) 바로 넘어가게
            Application.AddMessageFilter(this);
            Disposed += (s, e) => Application.RemoveMessageFilter(this);
            view.MouseEnter += (s, e) => { if (FindForm() != null && FindForm().ContainsFocus) view.Focus(); };
            VisibleChanged += (s, e) => { if (Visible && view.Visible) view.Focus(); };
        }

        public bool PreFilterMessage(ref Message m)
        {
            if (m.Msg != 0x020A || !Visible || !view.Visible || !view.IsHandleCreated) return false;
            var form = FindForm();
            if (form == null || Form.ActiveForm != form) return false;
            var pt = view.PointToClient(Cursor.Position);
            if (!view.ClientRectangle.Contains(pt)) return false;
            int delta = (short)(((long)m.WParam >> 16) & 0xFFFF);
            view.Wheel(delta, pt);
            return true;
        }

        int S(int px) { return (int)Math.Round(px * k); }

        // 화면 배율 (창 핸들을 미리 만들지 않도록 화면 전체 DC로 읽음)
        public static float ScreenScale()
        {
            try { using (var g = Graphics.FromHwnd(IntPtr.Zero)) return Math.Max(1f, g.DpiX / 96f); } catch { return 1f; }
        }
        Label Gap() { return new Label { Width = S(10), Margin = new Padding(0) }; }

        RButton B(string t, int w, string tp)
        {
            var b = new RButton { Text = t, Width = S(w), Height = S(32), Margin = new Padding(0, S(2), S(4), S(2)) };
            if (tp != null) tip.SetToolTip(b, tp);
            return b;
        }

        void SetThumbs(bool on)
        {
            showThumbs = on;
            bool vis = on && !full;
            main.SuspendLayout();
            if (!vis) thumbs.Visible = false;
            main.RowStyles[3].Height = vis ? S(150) : 0;
            main.ResumeLayout(true);
            if (vis) thumbs.Visible = true;
            bThumbs.Kind = on ? RButton.Kinds.Primary : RButton.Kinds.Normal; bThumbs.Invalidate();
            if (on) { thumbs.Relayout(); if (idx >= 0) thumbs.EnsureVisible(idx); }
            view.Focus();
        }

        public List<string> Files { get { return files; } }
        public int Index { get { return idx; } }

        static bool IsImg(string f)
        {
            string n = Path.GetFileName(f);
            return Img.Exts.Contains(Path.GetExtension(f).ToLowerInvariant()) && !n.StartsWith(".") && !n.StartsWith("~$");
        }

        // ---------------------------------------------------------- 열기
        void OpenDialog()
        {
            using (var d = new OpenFileDialog { Multiselect = true, Title = "볼 사진 고르기", Filter = "사진|*.jpg;*.jpeg;*.png;*.tif;*.tiff;*.bmp|모든 파일|*.*" })
            {
                if (Directory.Exists(LastDir)) d.InitialDirectory = LastDir;
                if (d.ShowDialog(this) == DialogResult.OK) OpenPaths(d.FileNames);
            }
        }

        void OpenFolderDialog()
        {
            using (var d = new FolderBrowserDialog { Description = "볼 사진이 든 폴더" })
            {
                if (Directory.Exists(LastDir)) d.SelectedPath = LastDir;
                if (d.ShowDialog(this) == DialogResult.OK) OpenPaths(new[] { d.SelectedPath });
            }
        }

        void OpenResults()
        {
            string basis = idx >= 0 ? files[idx] : null;
            if (basis == null) return;
            string dir = Path.GetDirectoryName(basis), pn = Path.GetFileName(dir);
            if (pn == "_보정컬러" || pn == "_보정흑백") dir = Path.GetDirectoryName(dir);
            foreach (var sub in new[] { "_보정컬러", "_보정흑백" })
            {
                var d = Path.Combine(dir, sub);
                if (Directory.Exists(d) && Directory.GetFiles(d).Any(IsImg)) { OpenPaths(new[] { d }); return; }
            }
            name.Message = "이 폴더에는 아직 보정 결과(_보정컬러 · _보정흑백)가 없습니다";
        }

        // 사진 하나 → 같은 폴더 전체를 열고 그 사진부터 / 여러 장 → 그 사진들만 / 폴더 → 폴더 안 전체
        public void OpenPaths(IEnumerable<string> paths)
        {
            var list = paths.ToList();
            if (list.Count == 0) return;
            if (list.Count == 1 && File.Exists(list[0]) && IsImg(list[0]))
            {
                string dir = Path.GetDirectoryName(Path.GetFullPath(list[0]));
                List<string> all;
                try { all = Directory.GetFiles(dir).Where(IsImg).OrderBy(f => Path.GetFileName(f), Natural.Instance).ToList(); } catch { all = new List<string> { list[0] }; }
                SetFiles(all, Path.GetFullPath(list[0]));
                return;
            }
            var fs = new List<string>();
            foreach (var p in list)
            {
                if (Directory.Exists(p)) { try { fs.AddRange(Directory.GetFiles(p).Where(IsImg).OrderBy(f => Path.GetFileName(f), Natural.Instance)); } catch { } }
                else if (File.Exists(p) && IsImg(p)) fs.Add(Path.GetFullPath(p));
            }
            if (fs.Count == 0) { name.Message = "볼 사진이 없습니다 (jpg, png, tif, bmp)"; return; }
            SetFiles(fs, fs[0]);
        }

        public void SetFiles(List<string> list, string start)
        {
            files.Clear(); files.AddRange(list);
            int i = files.FindIndex(f => string.Equals(f, start, StringComparison.OrdinalIgnoreCase));
            idx = -1;
            if (files.Count > 0) LastDir = Path.GetDirectoryName(files[0]);
            thumbs.Relayout();
            Go(Math.Max(0, i));
        }

        public void Go(int i)
        {
            if (files.Count == 0) return;
            i = Math.Max(0, Math.Min(files.Count - 1, i));
            if (i == idx && view.HasImage) return;
            idx = i; viewRot = 0;
            if (thumbs.Visible) thumbs.EnsureVisible(idx);
            Display();
        }

        // ---------------------------------------------------------- 보여 주기
        async void Display()
        {
            UpdateUi();
            if (idx < 0) return;
            int gen = ++loadGen;
            string path = files[idx];
            var paths = compare ? Pair(path) : new List<Tuple<string, string>> { Tuple.Create(path, "") };
            int rot = viewRot;
            // 이름은 사진을 다 불러오기 전에 바로 바꿔 줌 (넘길 때 바로 보이게)
            SetName(path, cache.ContainsKey(path) ? cache[path] : null, null);
            if (view.Visible && FindForm() != null && FindForm().ContainsFocus && !view.Focused) view.Focus();
            if (compare && paths.Count == 1) name.Message = "짝이 되는 " + (IsResult(path) ? "원본" : "보정 결과(_보정컬러 · _보정흑백)") + "을 찾지 못했습니다";
            var need = paths.Where(p => !cache.ContainsKey(p.Item1)).Select(p => p.Item1).ToList();
            if (need.Count > 0)
            {
                view.Loading = true; view.Invalidate();
                var loaded = new Dictionary<string, Bitmap>();
                string err = null;
                await Task.Run(() =>
                {
                    foreach (var p in need)
                    {
                        try { loaded[p] = LoadBig(p); } catch (Exception ex) { err = ex.Message; }
                    }
                });
                foreach (var kv in loaded) Put(kv.Key, kv.Value);
                if (gen != loadGen) return;
                view.Loading = false;
                if (err != null && !paths.Any(p => cache.ContainsKey(p.Item1))) { view.SetPanes(null); name.Message = "열 수 없는 사진입니다: " + err; return; }
            }
            if (gen != loadGen) return;
            var panes = new List<ImgView.Pane>();
            foreach (var p in paths)
            {
                Bitmap b;
                if (!cache.TryGetValue(p.Item1, out b)) continue;
                panes.Add(new ImgView.Pane { Bmp = rot == 0 ? b : Rot(b, rot), Owned = rot != 0, Label = p.Item2 });
            }
            view.SetPanes(panes, keepZoom: false);
            if (!(compare && paths.Count == 1))
                SetName(path, cache.ContainsKey(path) ? cache[path] : null, compare ? "나란히: " + string.Join(" | ", paths.Select(p => p.Item2)) : null);
            Preload(idx + 1);
            Preload(idx - 1);
        }

        void SetName(string path, Bitmap b, string extra)
        {
            long size = 0; try { size = new FileInfo(path).Length; } catch { }
            string sz = size >= 1 << 20 ? (size / 1048576.0).ToString("0.0") + "MB" : (size / 1024.0).ToString("0") + "KB";
            string dims = "";
            if (b != null)
            {
                dims = b.Width + "×" + b.Height + "  ·  ";
                if (b.HorizontalResolution >= 50 && Math.Abs(b.HorizontalResolution - 96) > 0.5) dims += (int)Math.Round(b.HorizontalResolution) + "dpi  ·  ";
            }
            name.Counter = (idx + 1).ToString("N0") + " / " + files.Count.ToString("N0");
            name.Title = Path.GetFileName(path);
            name.Sub = dims + sz + "   ·   " + Path.GetDirectoryName(path) + (extra != null ? "   ·   " + extra : "");
            name.Message = null;
            name.CanPrev = idx > 0; name.CanNext = idx < files.Count - 1;
            name.Invalidate();
            view.Caption = (idx + 1) + " / " + files.Count + "    " + Path.GetFileName(path);
            view.CanPrev = name.CanPrev; view.CanNext = name.CanNext;
        }

        static Bitmap Rot(Bitmap b, int q) { return Px.From(b).Rotate(q).ToBitmap(b.HorizontalResolution, b.VerticalResolution); }

        static Bitmap LoadBig(string p)
        {
            float dx, dy;
            var b = Img.Load(p, out dx, out dy);
            if (Math.Max(b.Width, b.Height) > MaxSide) { var s = Img.Shrink(b, MaxSide); b.Dispose(); b = s; }
            if (dx >= 50) b.SetResolution(dx, dy);
            return b;
        }

        void Put(string key, Bitmap b)
        {
            if (cache.ContainsKey(key)) { b.Dispose(); return; }
            cache[key] = b; cacheOrder.Add(key);
            // 메모리 아끼기: 최근 5장만 (나란히 볼 때 3장 + 앞뒤 1장씩)
            while (cacheOrder.Count > 5)
            {
                var old = cacheOrder[0]; cacheOrder.RemoveAt(0);
                Bitmap ob;
                if (cache.TryGetValue(old, out ob) && !view.Uses(ob)) { cache.Remove(old); ob.Dispose(); }
                else if (ob != null) { cacheOrder.Add(old); if (cacheOrder.Count > 9) break; }
            }
        }

        readonly HashSet<string> preloading = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        async void Preload(int i)
        {
            if (i < 0 || i >= files.Count || compare) return;
            string p = files[i];
            if (cache.ContainsKey(p) || preloading.Contains(p)) return;
            preloading.Add(p);
            Bitmap b = null;
            await Task.Run(() => { try { b = LoadBig(p); } catch { } });
            preloading.Remove(p);
            if (b != null) Put(p, b);
        }

        void UpdateUi()
        {
            emptyHint.Visible = files.Count == 0;
            view.Visible = files.Count > 0;
            if (files.Count == 0)
            {
                name.Title = null; name.Counter = null; name.Sub = null;
                name.Message = "열린 사진 없음  ·  사진이나 폴더를 끌어다 놓으세요";
                name.Invalidate();
            }
            thumbs.Invalidate();
        }

        // ---------------------------------------------------------- 보정 전·후 짝 찾기
        static bool IsResult(string p) { var n = Path.GetFileName(Path.GetDirectoryName(p)); return n == "_보정컬러" || n == "_보정흑백"; }

        static List<Tuple<string, string>> Pair(string path)
        {
            var r = new List<Tuple<string, string>>();
            string dir = Path.GetDirectoryName(path), nm = Path.GetFileNameWithoutExtension(path);
            try
            {
                if (IsResult(path))
                {
                    string od = Path.GetDirectoryName(dir);
                    string bare = Regex.Replace(nm, @"_\d+$", "");
                    var orig = Directory.GetFiles(od).Where(IsImg).FirstOrDefault(f => Path.GetFileNameWithoutExtension(f) == nm)
                            ?? Directory.GetFiles(od).Where(IsImg).FirstOrDefault(f => Path.GetFileNameWithoutExtension(f) == bare);
                    if (orig != null) r.Add(Tuple.Create(orig, "원본"));
                    r.Add(Tuple.Create(path, Path.GetFileName(dir).TrimStart('_') + (nm != bare ? " " + nm.Substring(bare.Length) : "")));
                }
                else
                {
                    r.Add(Tuple.Create(path, "원본"));
                    foreach (var sub in new[] { "_보정컬러", "_보정흑백" })
                    {
                        var d = Path.Combine(dir, sub);
                        if (!Directory.Exists(d)) continue;
                        foreach (var f in Directory.GetFiles(d).Where(IsImg).Where(f => { var n = Path.GetFileNameWithoutExtension(f); return n == nm || Regex.IsMatch(n, "^" + Regex.Escape(nm) + @"_\d+$"); }).OrderBy(f => Path.GetFileName(f), Natural.Instance))
                        {
                            var n = Path.GetFileNameWithoutExtension(f);
                            r.Add(Tuple.Create(f, sub.TrimStart('_') + (n != nm ? " " + n.Substring(nm.Length) : "")));
                        }
                        if (r.Count >= 3) break;   // 컬러 결과가 있으면 그것만 (화면이 너무 잘게 나뉘지 않게)
                    }
                }
            }
            catch { }
            return r.Take(3).ToList();
        }

        // ---------------------------------------------------------- 전체 화면
        void ToggleFull()
        {
            full = !full;
            bar.Visible = !full; name.Visible = !full;
            bool tv = showThumbs && !full;
            if (!tv) thumbs.Visible = false;
            main.RowStyles[0].Height = full ? 0 : S(42);
            main.RowStyles[1].Height = full ? 0 : S(64);
            main.RowStyles[3].Height = tv ? S(150) : 0;
            if (tv) thumbs.Visible = true;
            view.Dark = full;
            if (FullScreenChanged != null) FullScreenChanged(full);
            view.Invalidate();
            view.Focus();
        }

        protected override bool ProcessCmdKey(ref Message msg, Keys keyData)
        {
            if (!Visible) return base.ProcessCmdKey(ref msg, keyData);
            switch (keyData)
            {
                case Keys.Right: case Keys.PageDown: case Keys.Space: case Keys.Down: Go(idx + 1); return true;
                case Keys.Left: case Keys.PageUp: case Keys.Back: case Keys.Up: Go(idx - 1); return true;
                case Keys.Home: Go(0); return true;
                case Keys.End: Go(files.Count - 1); return true;
                case Keys.Add: case Keys.Oemplus: view.ZoomBy(1.25f); return true;
                case Keys.Subtract: case Keys.OemMinus: view.ZoomBy(0.8f); return true;
                case Keys.D0: case Keys.NumPad0: view.Fit(); return true;
                case Keys.D1: case Keys.NumPad1: view.Actual(); return true;
                case Keys.R: viewRot = (viewRot + 1) % 4; Display(); return true;
                case Keys.C: bCompare.PerformClick(); return true;
                case Keys.T: SetThumbs(!showThumbs); return true;
                case Keys.F11: case Keys.Enter: ToggleFull(); return true;
                case Keys.Escape: if (full) { ToggleFull(); return true; } break;
            }
            return base.ProcessCmdKey(ref msg, keyData);
        }

        // ---------------------------------------------------------- 작은 그림 (뒤에서 그림)
        readonly Dictionary<string, Bitmap> thumbCache = new Dictionary<string, Bitmap>(StringComparer.OrdinalIgnoreCase);
        readonly Queue<string> thumbOrder = new Queue<string>();
        readonly HashSet<string> thumbBad = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        readonly object jl = new object();
        List<string> jobs = new List<string>();
        Thread worker;
        readonly AutoResetEvent wake = new AutoResetEvent(false);

        public Bitmap ThumbOf(string p) { Bitmap b; thumbCache.TryGetValue(p, out b); return b; }
        public bool ThumbBad(string p) { return thumbBad.Contains(p); }

        public void WantThumbs(List<string> vis)
        {
            var need = vis.Where(p => !thumbCache.ContainsKey(p) && !thumbBad.Contains(p)).ToList();
            lock (jl) jobs = need;
            if (need.Count == 0) return;
            if (worker == null)
            {
                worker = new Thread(Work) { IsBackground = true, Name = "thumbs" };
                worker.Start();
                Disposed += (s, e) => wake.Set();
            }
            wake.Set();
        }

        void Work()
        {
            while (!IsDisposed)
            {
                string job = null;
                lock (jl) if (jobs.Count > 0) { job = jobs[0]; jobs.RemoveAt(0); }
                if (job == null) { wake.WaitOne(1000); continue; }
                Bitmap b = null;
                try { b = MakeThumb(job, 240); } catch { b = null; }
                var jb = job; var bb = b;
                try
                {
                    BeginInvoke((Action)(() =>
                    {
                        if (bb == null) { thumbBad.Add(jb); thumbs.Invalidate(); return; }
                        if (thumbCache.ContainsKey(jb)) { bb.Dispose(); return; }
                        thumbCache[jb] = bb; thumbOrder.Enqueue(jb);
                        while (thumbOrder.Count > 800) { var o = thumbOrder.Dequeue(); Bitmap ob; if (thumbCache.TryGetValue(o, out ob)) { thumbCache.Remove(o); ob.Dispose(); } }
                        thumbs.Invalidate();
                    }));
                }
                catch { if (b != null) b.Dispose(); }
            }
        }

        // 작은 그림 (휴대폰 사진의 방향 정보 반영)
        static Bitmap MakeThumb(string path, int side)
        {
            byte[] bytes;
            using (var fs = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.ReadWrite))
            using (var ms0 = new MemoryStream()) { fs.CopyTo(ms0); bytes = ms0.ToArray(); }
            using (var ms = new MemoryStream(bytes))
            using (var img = Image.FromStream(ms))
            {
                int ori = 1;
                try
                {
                    if (img.PropertyIdList.Contains(0x0112))
                    {
                        var v = img.GetPropertyItem(0x0112).Value;
                        ori = BitConverter.ToUInt16(v, 0);
                        if ((ori < 1 || ori > 8) && v.Length >= 2) ori = (v[0] << 8) | v[1];
                    }
                }
                catch { }
                double s = Math.Min(1.0, side / (double)Math.Max(img.Width, img.Height));
                int w = Math.Max(1, (int)(img.Width * s)), h = Math.Max(1, (int)(img.Height * s));
                var b = new Bitmap(w, h, PixelFormat.Format24bppRgb);
                using (var g = Graphics.FromImage(b)) { g.Clear(Color.White); g.InterpolationMode = InterpolationMode.HighQualityBilinear; g.DrawImage(img, new Rectangle(0, 0, w, h)); }
                int q = 0; bool fx = false;
                switch (ori) { case 2: fx = true; break; case 3: q = 2; break; case 4: q = 2; fx = true; break; case 5: q = 1; fx = true; break; case 6: q = 1; break; case 7: q = 3; fx = true; break; case 8: q = 3; break; }
                if (q != 0 || fx) { var r = Px.From(b).Rotate(q, fx).ToBitmap(); b.Dispose(); b = r; }
                return b;
            }
        }
    }

    // ================================================================ 사진 위 이름 줄 (크게)
    public class NameBar : Control
    {
        public string Title, Sub, Counter, Message;
        public bool CanPrev, CanNext;
        public Action<int> Nav;
        Font fTitle, fSub, fCount;
        Rectangle rPrev, rNext; int hot;

        public NameBar()
        {
            SetStyle(ControlStyles.UserPaint | ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.ResizeRedraw, true);
            fTitle = new Font("맑은 고딕", 17f, FontStyle.Bold);
            fSub = new Font("맑은 고딕", 10.5f);
            fCount = new Font("맑은 고딕", 13f, FontStyle.Bold);
        }

        protected override void OnPaint(PaintEventArgs e)
        {
            var g = e.Graphics;
            g.Clear(Th.Bg);
            g.SmoothingMode = SmoothingMode.AntiAlias;
            var box = new RectangleF(0.5f, 0.5f, Width - 1.5f, Height - 1.5f);
            using (var path = Th.Round(box, 10)) using (var b = new SolidBrush(Color.White)) using (var pn = new Pen(Th.Mix(Th.Accent, Color.White, 0.7f), 1f))
            { g.FillPath(b, path); g.DrawPath(pn, path); }
            int pad = 12, h = Height;
            if (Title == null)
            {
                TextRenderer.DrawText(g, Message ?? "", fSub, new Rectangle(pad, 0, Width - 2 * pad, h), Th.Sub, TextFormatFlags.VerticalCenter | TextFormatFlags.EndEllipsis | TextFormatFlags.NoPrefix);
                rPrev = rNext = Rectangle.Empty;
                return;
            }
            // 오른쪽: 이전 · 번호 · 다음
            int bw = (int)(h * 0.78f), by = (h - bw) / 2;
            string cnt = Counter ?? "";
            var cs = TextRenderer.MeasureText(cnt, fCount);
            rNext = new Rectangle(Width - pad - bw, by, bw, bw);
            var rCount = new Rectangle(rNext.X - cs.Width - 16, 0, cs.Width + 12, h);
            rPrev = new Rectangle(rCount.X - bw - 4, by, bw, bw);
            DrawNav(g, rPrev, false, CanPrev, hot == -1);
            DrawNav(g, rNext, true, CanNext, hot == 1);
            TextRenderer.DrawText(g, cnt, fCount, rCount, Th.AccentDark, TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPrefix);
            // 왼쪽: 파일 이름 (크게) + 정보
            int right = rPrev.X - 12;
            var ts = TextRenderer.MeasureText(Title, fTitle);
            int th = ts.Height, sh = fSub.Height;
            int top = Math.Max(0, (h - th - sh + 2) / 2);
            TextRenderer.DrawText(g, Title, fTitle, new Rectangle(pad, top, right - pad, th), Th.Text, TextFormatFlags.EndEllipsis | TextFormatFlags.SingleLine | TextFormatFlags.NoPrefix);
            string sub = Message ?? Sub ?? "";
            TextRenderer.DrawText(g, sub, fSub, new Rectangle(pad + 2, top + th - 2, right - pad, sh + 2), Message != null ? Color.FromArgb(190, 90, 60) : Th.Sub,
                TextFormatFlags.EndEllipsis | TextFormatFlags.SingleLine | TextFormatFlags.NoPrefix);
        }

        void DrawNav(Graphics g, Rectangle r, bool next, bool on, bool hover)
        {
            var fill = !on ? Color.FromArgb(240, 238, 244) : hover ? Th.Accent : Th.AccentLight;
            var fore = !on ? Color.FromArgb(200, 196, 208) : hover ? Color.White : Th.AccentDark;
            using (var path = Th.Round(new RectangleF(r.X, r.Y, r.Width, r.Height), r.Height / 2f)) using (var b = new SolidBrush(fill)) g.FillPath(b, path);
            DrawChevron(g, r, next, fore, Math.Max(2f, r.Height / 11f));
        }

        public static void DrawChevron(Graphics g, Rectangle r, bool next, Color c, float w)
        {
            float cx = r.X + r.Width / 2f + (next ? r.Width * 0.05f : -r.Width * 0.05f), cy = r.Y + r.Height / 2f, s = r.Height * 0.2f;
            using (var pn = new Pen(c, w) { StartCap = LineCap.Round, EndCap = LineCap.Round, LineJoin = LineJoin.Round })
            {
                if (next) g.DrawLines(pn, new[] { new PointF(cx - s * 0.6f, cy - s), new PointF(cx + s * 0.5f, cy), new PointF(cx - s * 0.6f, cy + s) });
                else g.DrawLines(pn, new[] { new PointF(cx + s * 0.6f, cy - s), new PointF(cx - s * 0.5f, cy), new PointF(cx + s * 0.6f, cy + s) });
            }
        }

        protected override void OnMouseMove(MouseEventArgs e)
        {
            int h = rPrev.Contains(e.Location) ? -1 : rNext.Contains(e.Location) ? 1 : 0;
            Cursor = h != 0 ? Cursors.Hand : Cursors.Default;
            if (h != hot) { hot = h; Invalidate(); }
        }
        protected override void OnMouseLeave(EventArgs e) { if (hot != 0) { hot = 0; Invalidate(); } }
        protected override void OnMouseDown(MouseEventArgs e)
        {
            if (Nav == null || e.Button != MouseButtons.Left) return;
            if (rPrev.Contains(e.Location) && CanPrev) Nav(-1);
            else if (rNext.Contains(e.Location) && CanNext) Nav(1);
        }
    }

    // ================================================================ 아래 작은 그림 줄 (켰을 때만)
    public class ThumbBar : Control
    {
        readonly ViewerPanel v;
        int CellW = 150, off;            // off: 왼쪽으로 밀린 만큼 (픽셀)
        bool dragBar; int dragX0, dragOff0;
        readonly Font nameFont = new Font("맑은 고딕", 10f, FontStyle.Bold);
        const int BarH = 8;
        public ThumbBar(ViewerPanel viewer)
        {
            v = viewer;
            SetStyle(ControlStyles.UserPaint | ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.ResizeRedraw, true);
            BackColor = Color.FromArgb(241, 238, 246);
            CellW = (int)(150 * ViewerPanel.ScreenScale());
        }

        int Total { get { return v.Files.Count * CellW + 8; } }
        int MaxOff { get { return Math.Max(0, Total - ClientSize.Width); } }
        void SetOff(int o) { off = Math.Max(0, Math.Min(MaxOff, o)); Invalidate(); }

        public void Relayout() { off = 0; Invalidate(); }
        protected override void OnResize(EventArgs e) { base.OnResize(e); SetOff(off); }
        protected override void OnMouseWheel(MouseEventArgs e) { SetOff(off - e.Delta); }

        public void EnsureVisible(int i)
        {
            int left = 4 + i * CellW, w = ClientSize.Width;
            if (left < off) SetOff(left - CellW);
            else if (left + CellW > off + w) SetOff(left + 2 * CellW - w);
            else Invalidate();
        }

        Rectangle BarThumb()
        {
            int w = ClientSize.Width; if (Total <= w || w <= 0) return Rectangle.Empty;
            int tw = Math.Max(40, (int)((long)w * w / Total));
            int x = (int)((long)(w - tw) * off / Math.Max(1, MaxOff));
            return new Rectangle(x, ClientSize.Height - BarH - 1, tw, BarH);
        }

        protected override void OnPaint(PaintEventArgs e)
        {
            var g = e.Graphics;
            g.Clear(BackColor);
            g.InterpolationMode = InterpolationMode.HighQualityBilinear;
            var files = v.Files;
            int ox = -off;
            int first = Math.Max(0, off / CellW - 1), last = Math.Min(files.Count - 1, (off + ClientSize.Width) / CellW + 1);
            var vis = new List<string>();
            int H = ClientSize.Height - BarH - 2, nh = nameFont.Height + 6;
            for (int i = first; i <= last; i++)
            {
                var r = new Rectangle(4 + i * CellW + ox, 4, CellW - 8, H - 8);
                bool cur = i == v.Index;
                if (cur) using (var path = Th.Round(r, 8)) using (var b = new SolidBrush(Th.AccentLight)) using (var pn = new Pen(Th.Accent, 2f)) { g.FillPath(b, path); g.DrawPath(pn, path); }
                var box = new RectangleF(r.X + 6, r.Y + 5, r.Width - 12, r.Height - nh - 8);
                var t = v.ThumbOf(files[i]);
                vis.Add(files[i]);
                if (t != null && box.Width > 2 && box.Height > 2)
                {
                    float kk = Math.Min(box.Width / t.Width, box.Height / t.Height);
                    var d = new RectangleF(box.X + (box.Width - t.Width * kk) / 2, box.Y + (box.Height - t.Height * kk) / 2, t.Width * kk, t.Height * kk);
                    using (var sb = new SolidBrush(Color.FromArgb(40, 0, 0, 0))) g.FillRectangle(sb, d.X + 2, d.Y + 2, d.Width, d.Height);
                    g.DrawImage(t, d);
                }
                else if (box.Height > 10)
                    using (var pb = new SolidBrush(Color.FromArgb(228, 224, 236))) g.FillRectangle(pb, box.X + box.Width * 0.2f, box.Y + 4, box.Width * 0.6f, box.Height - 8);
                if (v.ThumbBad(files[i])) TextRenderer.DrawText(g, "열 수 없음", Font, Rectangle.Round(box), Color.FromArgb(190, 80, 80), TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter);
                TextRenderer.DrawText(g, Path.GetFileName(files[i]), nameFont, new Rectangle(r.X + 2, r.Bottom - nh - 2, r.Width - 4, nh), cur ? Th.AccentDark : Th.Text,
                    TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.EndEllipsis | TextFormatFlags.SingleLine | TextFormatFlags.NoPrefix);
            }
            var bt = BarThumb();
            if (!bt.IsEmpty)
            {
                g.SmoothingMode = SmoothingMode.AntiAlias;
                using (var tr = new SolidBrush(Color.FromArgb(226, 221, 234))) g.FillRectangle(tr, 0, bt.Y, ClientSize.Width, bt.Height);
                using (var path = Th.Round(new RectangleF(bt.X, bt.Y, bt.Width, bt.Height), 4)) using (var b = new SolidBrush(Th.Mix(Th.Accent, Color.White, 0.3f))) g.FillPath(b, path);
            }
            v.WantThumbs(vis);
        }

        protected override void OnMouseDown(MouseEventArgs e)
        {
            var bt = BarThumb();
            if (!bt.IsEmpty && e.Y >= bt.Y - 4)
            {
                if (bt.Contains(e.X, bt.Y + 1)) { dragBar = true; dragX0 = e.X; dragOff0 = off; }
                else SetOff(off + (e.X < bt.X ? -ClientSize.Width : ClientSize.Width));
                return;
            }
            int i = (e.X + off - 4) / CellW;
            if (i >= 0 && i < v.Files.Count) v.Go(i);
        }
        protected override void OnMouseMove(MouseEventArgs e)
        {
            if (!dragBar) return;
            var bt = BarThumb(); int w = ClientSize.Width;
            if (bt.IsEmpty || w - bt.Width <= 0) return;
            SetOff(dragOff0 + (int)((long)(e.X - dragX0) * MaxOff / (w - bt.Width)));
        }
        protected override void OnMouseUp(MouseEventArgs e) { dragBar = false; }
    }

    // ================================================================ 큰 그림 (여러 장 나란히도) + 양쪽 화살표
    public class ImgView : Control
    {
        public class Pane { public Bitmap Bmp; public bool Owned; public string Label; public Bitmap FitCache; public Size FitFor; }
        List<Pane> panes = new List<Pane>();
        float zf = 1;                 // 창 맞춤 대비 배율
        PointF center = new PointF(0.5f, 0.5f);   // 보는 가운데 (그림 비율)
        bool dragging, interacting; Point dragFrom; PointF centerFrom;
        public bool Loading, Dark, CanPrev, CanNext;
        public string Caption;
        public Action<int> Nav;
        int hot;                      // 화살표 위에 마우스: -1 왼쪽, 1 오른쪽
        int wheelAcc; DateTime lastWheelNav = DateTime.MinValue;
        readonly System.Windows.Forms.Timer settle = new System.Windows.Forms.Timer { Interval = 180 };
        readonly float k = 1f;
        readonly Font capFont = new Font("맑은 고딕", 13f, FontStyle.Bold);

        public ImgView()
        {
            SetStyle(ControlStyles.UserPaint | ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.ResizeRedraw | ControlStyles.Selectable, true);
            BackColor = Color.FromArgb(236, 232, 243);
            settle.Tick += (s, e) => { settle.Stop(); interacting = false; Invalidate(); };
            k = ViewerPanel.ScreenScale();
        }

        public bool HasImage { get { return panes.Count > 0; } }
        public bool Uses(Bitmap b) { return panes.Any(p => p.Bmp == b); }

        public void SetPanes(List<Pane> ps, bool keepZoom = false)
        {
            foreach (var p in panes) { if (p.Owned) p.Bmp.Dispose(); if (p.FitCache != null) p.FitCache.Dispose(); }
            panes = ps ?? new List<Pane>();
            if (!keepZoom) { zf = 1; center = new PointF(0.5f, 0.5f); }
            Invalidate();
        }

        // 양쪽 화살표 자리 (사진 위에 반투명 동그라미)
        int ArrowSize { get { return (int)Math.Max(44 * k, Math.Min(80 * k, Height * 0.11f)); } }
        Rectangle ArrowRect(int side)
        {
            int s = ArrowSize, m = (int)(14 * k);
            int y = Height / 2 - s / 2;
            return side < 0 ? new Rectangle(m, y, s, s) : new Rectangle(Width - m - s, y, s, s);
        }
        // 누르면 넘어가는 영역: 화살표 둘레의 세로 띠 (조금 넉넉하게)
        Rectangle ArrowZone(int side)
        {
            var r = ArrowRect(side);
            int w = r.Width + (int)(28 * k);
            int hgt = Math.Max(r.Height * 3, Height / 3);
            return side < 0 ? new Rectangle(0, Height / 2 - hgt / 2, w, hgt) : new Rectangle(Width - w, Height / 2 - hgt / 2, w, hgt);
        }
        int ZoneAt(Point p)
        {
            if (panes.Count == 0) return 0;
            if (CanPrev && ArrowZone(-1).Contains(p)) return -1;
            if (CanNext && ArrowZone(1).Contains(p)) return 1;
            return 0;
        }

        List<Rectangle> PaneRects()
        {
            var list = new List<Rectangle>();
            int n = Math.Max(1, panes.Count), gap = 8, top = panes.Count > 1 ? 24 : 0;
            // 양쪽 화살표 자리만큼 비워 둠 (사진을 가리지 않게)
            int side = ArrowSize + (int)(22 * k);
            int w = (Width - 2 * side - gap * (n - 1)) / n;
            for (int i = 0; i < n; i++) list.Add(new Rectangle(side + i * (w + gap), 8 + top, Math.Max(10, w), Math.Max(10, Height - 16 - top)));
            return list;
        }

        float FitScale(Pane p, Rectangle r) { return Math.Min(r.Width / (float)p.Bmp.Width, r.Height / (float)p.Bmp.Height); }

        public void Fit() { zf = 1; center = new PointF(0.5f, 0.5f); Invalidate(); }

        public void Actual()
        {
            if (panes.Count == 0) return;
            var r = PaneRects()[0];
            zf = 1 / FitScale(panes[0], r);
            Clamp(); Invalidate();
        }

        public void ZoomBy(float f) { ZoomAt(f, new Point(Width / 2, Height / 2)); }

        void ZoomAt(float f, Point at)
        {
            if (panes.Count == 0) return;
            var rects = PaneRects();
            int pi = Math.Max(0, rects.FindIndex(r => r.Contains(at)));
            var r0 = rects[Math.Min(pi, rects.Count - 1)]; var p0 = panes[Math.Min(pi, panes.Count - 1)];
            float s0 = FitScale(p0, r0) * zf;
            float ix = center.X + (at.X - (r0.X + r0.Width / 2f)) / (s0 * p0.Bmp.Width);
            float iy = center.Y + (at.Y - (r0.Y + r0.Height / 2f)) / (s0 * p0.Bmp.Height);
            float nz = Math.Max(1, Math.Min(40, zf * f));
            float s1 = FitScale(p0, r0) * nz;
            center = new PointF(ix - (at.X - (r0.X + r0.Width / 2f)) / (s1 * p0.Bmp.Width), iy - (at.Y - (r0.Y + r0.Height / 2f)) / (s1 * p0.Bmp.Height));
            zf = nz;
            Clamp();
            interacting = true; settle.Stop(); settle.Start();
            Invalidate();
        }

        void Clamp()
        {
            if (zf <= 1.001f) { zf = 1; center = new PointF(0.5f, 0.5f); return; }
            float h = 0.5f / zf;
            center = new PointF(Math.Max(h, Math.Min(1 - h, center.X)), Math.Max(h, Math.Min(1 - h, center.Y)));
        }

        protected override void OnPaint(PaintEventArgs e)
        {
            var g = e.Graphics;
            g.Clear(Dark ? Color.FromArgb(28, 26, 32) : BackColor);
            if (panes.Count == 0)
            {
                if (Loading) TextRenderer.DrawText(g, "불러오는 중…", capFont, ClientRectangle, Dark ? Color.Silver : Th.Sub, TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter);
                return;
            }
            var rects = PaneRects();
            for (int i = 0; i < panes.Count && i < rects.Count; i++)
            {
                var p = panes[i]; var r = rects[i];
                if (panes.Count > 1)
                {
                    var lr = new Rectangle(r.X, r.Y - 22, r.Width, 20);
                    using (var lf = new Font(Font, FontStyle.Bold))
                        TextRenderer.DrawText(g, p.Label, lf, lr, Dark ? Color.Gainsboro : Th.AccentDark, TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPrefix);
                }
                float fit = FitScale(p, r), s = fit * zf;
                int W = p.Bmp.Width, H = p.Bmp.Height;
                float x0 = r.X + r.Width / 2f - center.X * W * s, y0 = r.Y + r.Height / 2f - center.Y * H * s;
                var dest = new RectangleF(x0, y0, W * s, H * s);
                var st = g.Save();
                // 확대했을 때는 화살표 자리까지 써서 넓게 보여 줌
                g.SetClip(zf > 1.001f && panes.Count == 1 ? new Rectangle(0, 0, Width, Height) : r);
                using (var sb = new SolidBrush(Color.FromArgb(Dark ? 90 : 45, 0, 0, 0))) g.FillRectangle(sb, dest.X + 3, dest.Y + 4, dest.Width, dest.Height);
                if (zf <= 1.001f)
                {
                    var sz = new Size(Math.Max(1, (int)Math.Round(dest.Width)), Math.Max(1, (int)Math.Round(dest.Height)));
                    if (p.FitCache == null || p.FitFor != sz)
                    {
                        if (p.FitCache != null) p.FitCache.Dispose();
                        p.FitCache = new Bitmap(sz.Width, sz.Height, PixelFormat.Format24bppRgb);
                        using (var gg = Graphics.FromImage(p.FitCache)) { gg.InterpolationMode = InterpolationMode.HighQualityBicubic; gg.PixelOffsetMode = PixelOffsetMode.HighQuality; gg.DrawImage(p.Bmp, new Rectangle(0, 0, sz.Width, sz.Height)); }
                        p.FitFor = sz;
                    }
                    g.DrawImageUnscaled(p.FitCache, (int)Math.Round(dest.X), (int)Math.Round(dest.Y));
                }
                else
                {
                    var clip = Rectangle.Round(g.ClipBounds);
                    float sx0 = Math.Max(0, (clip.Left - x0) / s), sy0 = Math.Max(0, (clip.Top - y0) / s);
                    float sx1 = Math.Min(W, (clip.Right - x0) / s + 1), sy1 = Math.Min(H, (clip.Bottom - y0) / s + 1);
                    if (sx1 > sx0 && sy1 > sy0)
                    {
                        g.InterpolationMode = s >= 3 ? InterpolationMode.NearestNeighbor : interacting ? InterpolationMode.Bilinear : InterpolationMode.HighQualityBicubic;
                        g.PixelOffsetMode = PixelOffsetMode.Half;
                        var src = RectangleF.FromLTRB(sx0, sy0, sx1, sy1);
                        var dr = new RectangleF(x0 + sx0 * s, y0 + sy0 * s, (sx1 - sx0) * s, (sy1 - sy0) * s);
                        g.DrawImage(p.Bmp, dr, src, GraphicsUnit.Pixel);
                    }
                }
                g.Restore(st);
            }
            g.SmoothingMode = SmoothingMode.AntiAlias;
            g.InterpolationMode = InterpolationMode.Default; g.PixelOffsetMode = PixelOffsetMode.Default;
            // 양쪽 화살표
            DrawArrow(g, -1, CanPrev);
            DrawArrow(g, 1, CanNext);
            // 전체 화면일 때: 위쪽에 번호와 파일 이름
            if (Dark && !string.IsNullOrEmpty(Caption))
            {
                var cs = TextRenderer.MeasureText(Caption, capFont);
                var cr = new Rectangle(Width / 2 - cs.Width / 2 - 14, 10, cs.Width + 28, cs.Height + 10);
                using (var path = Th.Round(new RectangleF(cr.X, cr.Y, cr.Width, cr.Height), 10)) using (var b = new SolidBrush(Color.FromArgb(170, 0, 0, 0))) g.FillPath(b, path);
                TextRenderer.DrawText(g, Caption, capFont, cr, Color.White, TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPrefix);
            }
            string z = (int)Math.Round(FitScale(panes[0], rects[0]) * zf * 100) + "%";
            var zs = TextRenderer.MeasureText(z, Font);
            var zr = new Rectangle(Width - zs.Width - 22, Height - zs.Height - 16, zs.Width + 12, zs.Height + 6);
            using (var path = Th.Round(new RectangleF(zr.X, zr.Y, zr.Width, zr.Height), 6)) using (var b = new SolidBrush(Color.FromArgb(200, 255, 255, 255))) g.FillPath(b, path);
            TextRenderer.DrawText(g, z, Font, zr, Th.Sub, TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter);
        }

        void DrawArrow(Graphics g, int side, bool on)
        {
            if (!on) return;
            var r = ArrowRect(side);
            bool hv = hot == side;
            Color fill = Dark ? Color.FromArgb(hv ? 200 : 110, 255, 255, 255) : hv ? Th.Accent : Color.FromArgb(205, 255, 255, 255);
            Color fore = Dark ? Color.FromArgb(40, 36, 46) : hv ? Color.White : Th.AccentDark;
            using (var sb = new SolidBrush(Color.FromArgb(Dark ? 0 : 40, 60, 40, 90))) g.FillEllipse(sb, r.X + 1, r.Y + 3, r.Width, r.Height);
            using (var b = new SolidBrush(fill)) g.FillEllipse(b, r);
            if (!Dark && !hv) using (var pn = new Pen(Th.Mix(Th.Accent, Color.White, 0.45f), 1.5f)) g.DrawEllipse(pn, r);
            NameBar.DrawChevron(g, r, side > 0, fore, Math.Max(3f, r.Width / 12f));
        }

        protected override void OnMouseDown(MouseEventArgs e)
        {
            Focus();
            int zn = ZoneAt(e.Location);
            if (e.Button == MouseButtons.Left && zn != 0 && Nav != null) { Nav(zn); return; }
            if (e.Button == MouseButtons.Left && zf > 1.001f) { dragging = true; dragFrom = e.Location; centerFrom = center; Cursor = Cursors.SizeAll; }
        }

        protected override void OnMouseMove(MouseEventArgs e)
        {
            if (!dragging)
            {
                int h = ZoneAt(e.Location);
                if (h != hot) { hot = h; Invalidate(); }
                Cursor = h != 0 ? Cursors.Hand : zf > 1.001f ? Cursors.SizeAll : Cursors.Default;
                return;
            }
            if (panes.Count == 0) return;
            var r = PaneRects()[0]; var p = panes[0];
            float s = FitScale(p, r) * zf;
            center = new PointF(centerFrom.X - (e.X - dragFrom.X) / (s * p.Bmp.Width), centerFrom.Y - (e.Y - dragFrom.Y) / (s * p.Bmp.Height));
            Clamp();
            interacting = true; settle.Stop(); settle.Start();
            Invalidate();
        }

        protected override void OnMouseLeave(EventArgs e) { if (hot != 0) { hot = 0; Invalidate(); } base.OnMouseLeave(e); }
        protected override void OnMouseUp(MouseEventArgs e) { dragging = false; Cursor = Cursors.Default; }

        protected override void OnMouseDoubleClick(MouseEventArgs e)
        {
            if (panes.Count == 0 || ZoneAt(e.Location) != 0) return;
            if (zf > 1.001f) { Fit(); return; }
            var r = PaneRects()[0];
            ZoomAt(1 / FitScale(panes[0], r), e.Location);
        }

        // 휠: 앞뒤 사진 넘기기 / Ctrl+휠: 확대·축소 (마우스 자리 기준)
        protected override void OnMouseWheel(MouseEventArgs e) { Wheel(e.Delta, e.Location); }

        public void Wheel(int delta, Point at)
        {
            if ((ModifierKeys & Keys.Control) != 0) { ZoomAt(delta > 0 ? 1.25f : 0.8f, at); return; }
            if (Nav == null) return;
            wheelAcc += delta;
            if (Math.Abs(wheelAcc) < 120) return;              // 터치패드처럼 조금씩 굴러가는 것은 모아서
            int dir = wheelAcc > 0 ? -1 : 1;
            wheelAcc = 0;
            if ((DateTime.Now - lastWheelNav).TotalMilliseconds < 90) return;   // 한 번에 여러 장 건너뛰지 않게
            lastWheelNav = DateTime.Now;
            Nav(dir);
        }
    }

    // ================================================================ 아무것도 안 열었을 때
    public class ViewHint : Panel
    {
        readonly Image badge = Th.Resource("badge.png");
        public ViewHint() { SetStyle(ControlStyles.UserPaint | ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.ResizeRedraw, true); Cursor = Cursors.Hand; }
        protected override void OnPaint(PaintEventArgs e)
        {
            var g = e.Graphics;
            g.Clear(Th.Bg);
            g.SmoothingMode = SmoothingMode.AntiAlias; g.InterpolationMode = InterpolationMode.HighQualityBicubic;
            var box = new RectangleF(2, 2, Width - 5, Height - 5);
            using (var path = Th.Round(box, 16)) using (var b = new SolidBrush(Color.FromArgb(244, 241, 248))) using (var pn = new Pen(Th.Mix(Th.Accent, Color.White, 0.25f), 2f) { DashStyle = DashStyle.Dash })
            { g.FillPath(b, path); g.DrawPath(pn, path); }
            int bs = Math.Min(130, (int)(Math.Min(box.Width, box.Height) * 0.35f));
            float cy = box.Y + box.Height / 2f;
            if (badge != null && bs > 24) g.DrawImage(badge, new RectangleF(box.X + box.Width / 2f - bs / 2f, cy - bs - 8, bs, bs));
            using (var f = new Font("맑은 고딕", 15F, FontStyle.Bold))
                TextRenderer.DrawText(g, "사진이나 폴더를 여기에 끌어다 놓으세요", f, new Rectangle((int)box.X, (int)cy + 6, (int)box.Width, 34), Th.Text, TextFormatFlags.HorizontalCenter);
            using (var f2 = new Font("맑은 고딕", 11F))
                TextRenderer.DrawText(g, "휠을 굴리거나 양쪽 화살표를 누르면 다음·이전 사진으로 넘어갑니다\nCtrl+휠로 확대, 끌어서 옮겨 보기 · '보정 전·후 나란히'로 원본과 결과를 같이 비교\n(누르면 사진 고르기)", f2,
                    new Rectangle((int)box.X, (int)cy + 46, (int)box.Width, 80), Th.Sub, TextFormatFlags.HorizontalCenter);
        }
    }
}

// 용량 맞춤 변환 프로그램 1.9 — 화면(MainForm) 새로 짠 판
// 변환 엔진(ImageFitter, PdfShrinker, Theme, 꾸밈 컨트롤)은 1.8 그대로 사용
using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.Diagnostics;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace SizeFitResizer
{
    public sealed class Item
    {
        public string FullPath, BaseDir, Rel;
        public long Size;
        public bool IsPdf;
        // 목록 표시용
        public string OutSize = "", OutRes = "", Note = "", Tip = null;
        public Color Fore = Theme.Text;
    }

    // 진행 글씨: 창 너비 전체를 쓰고, 바뀔 때마다 통째로 다시 그림 (Label은 자주 바뀌면 글씨가 잘려 보이는 경우가 있음)
    public sealed class TextLine : Control
    {
        public TextLine()
        {
            SetStyle(ControlStyles.UserPaint | ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.ResizeRedraw, true);
            BackColor = Theme.Bg;
        }
        protected override void OnTextChanged(EventArgs e) { base.OnTextChanged(e); Invalidate(); }
        protected override void OnPaint(PaintEventArgs e)
        {
            e.Graphics.Clear(BackColor);
            TextRenderer.DrawText(e.Graphics, Text ?? "", Font, ClientRectangle, ForeColor,
                TextFormatFlags.Left | TextFormatFlags.VerticalCenter | TextFormatFlags.EndEllipsis | TextFormatFlags.SingleLine | TextFormatFlags.NoPrefix);
        }
    }

    public enum JobState { Waiting, Running, Done, Skipped, Stopped }

    public sealed class Job
    {
        public Item Item;
        public string Dst, Root, Folder;
        public bool Copy;
        public int Index;
        public volatile JobState State;
        public FitResult Result;
        public bool Uniform;      // 같은 폴더 같은 비율로 줄였는지
        public bool UniformSolo;  // 같은 비율로는 넘쳐서 이 쪽만 따로 줄였는지
    }

    public sealed class MainForm : Form
    {
        const string AppTitle = "용량 맞춤 변환 프로그램";
        const string AppVersion = "1.9.3";
        const string OutPrefix = "_리사이즈_";

        readonly List<Item> items = new List<Item>();
        readonly HashSet<string> seen = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        readonly ToolTip tip = new ToolTip { AutoPopDelay = 20000 };
        readonly SemaphoreSlim pdfGate = new SemaphoreSlim(1, 1);
        CancellationTokenSource cts;
        bool running, compact, closeAfter;

        ListView list; DropZone lblDrop; Label lblCount, lblOutEx; TextLine lblStatus, lblSub;
        NumericUpDown numKb, numQ, numPdf, numPdfPage, numMinEdge;
        CheckBox chkMinEdge, chkStrip, chkKeep, chkSub, chkOpen, chkUniform, chkSkip;
        RadioButton rbPdfFile, rbPdfPage, rbInside, rbCustom;
        TextBox txtOut;
        Button btnAddFolder, btnAddFiles, btnRemove, btnClear, btnOutBrowse, btnStart, btnStop;
        CuteProgress bar;
        Font headFont;
        System.Windows.Forms.Timer uiTimer;

        // 진행 상황 (작업 스레드가 쓰고 화면 타이머가 읽음)
        RunState run;
        int fixedHeight;

        sealed class RunState
        {
            public List<Job> Jobs; public int Total, Done; public Stopwatch Sw; public DateTime StartAt;
            public string Phase = ""; public volatile string Current = ""; public int LastIndex = -1;
            public bool Finished; public bool Stopped;
            public long MaxBytes, PdfMaxBytes; public int MinQ, MinEdge; public bool PdfPerPage, Strip, Keep, UniformOn, SkipOn;
            public string Custom;
        }

        public MainForm(string[] startPaths = null)
        {
            Text = AppTitle + " — 국사편찬위원회 사료조사실 전자사료관 업로드용";
            Font = new Font("맑은 고딕", 9f);
            AutoScaleMode = AutoScaleMode.Font;
            StartPosition = FormStartPosition.CenterScreen;
            try { Icon = Icon.ExtractAssociatedIcon(Application.ExecutablePath); } catch { }
            BuildUi();
            {
                // 창 크기를 글자 크기(화면 배율)에 맞춰 정함 — 아래쪽 진행 표시가 화면 밖으로 나가지 않게
                var wa = Screen.PrimaryScreen.WorkingArea;
                int fh = Font.Height;
                int chrome = SystemInformation.CaptionHeight + SystemInformation.FrameBorderSize.Height * 2 + 8;
                int wantH = fixedHeight + fh * 22 + chrome, minH = fixedHeight + fh * 5 + chrome;
                int wantW = fh * 68, minW = fh * 50;
                MinimumSize = new Size(Math.Min(minW, wa.Width - 10), Math.Min(minH, wa.Height - 10));
                Size = new Size(Math.Min(wantW, wa.Width - 20), Math.Min(wantH, wa.Height - 10));
            }
            LoadSettings();
            UpdateOutLabel();
            UpdateCount();
            uiTimer = new System.Windows.Forms.Timer { Interval = 300 };
            uiTimer.Tick += (s, e) => Tick();
            Shown += (s, e) =>
            {
                FitToScreen();
                FitLastColumn();
                if (startPaths != null && startPaths.Length > 0) AddPaths(startPaths);
            };
            FormClosing += (s, e) =>
            {
                if (running)
                {
                    e.Cancel = true;
                    if (closeAfter) return;
                    if (MessageBox.Show(this, "변환 중입니다. 중지하고 닫을까요?\n(지금 처리 중인 파일까지 마치고, 끝난 만큼은 보고서로 남긴 뒤 닫습니다)", AppTitle,
                        MessageBoxButtons.YesNo, MessageBoxIcon.Question) != DialogResult.Yes) return;
                    closeAfter = true;
                    StopClicked();
                    lblStatus.Text = "중지하는 중… 끝난 만큼 보고서를 남기고 창을 닫을게요";
                    return;
                }
                SaveSettings();
            };
        }

        // 화면이 작거나 배율이 커서 창 아래(진행 글씨)가 화면 밖으로 나가지 않게
        void FitToScreen()
        {
            var wa = Screen.FromControl(this).WorkingArea;
            if (Height > wa.Height) Height = wa.Height;
            if (Width > wa.Width) Width = wa.Width;
            if (Bottom > wa.Bottom) Top = Math.Max(wa.Top, wa.Bottom - Height);
            if (Top < wa.Top) Top = wa.Top;
            if (Right > wa.Right) Left = Math.Max(wa.Left, wa.Right - Width);
        }

        // ------------------------------------------------------------------ 화면
        void BuildUi()
        {
            SuspendLayout();
            BackColor = Theme.Bg; ForeColor = Theme.Text;
            var wa = Screen.PrimaryScreen.WorkingArea;
            int fh0 = Font.Height;
            // 배율까지 생각해서 세로가 모자라면 촘촘하게
            compact = wa.Height < 46 * fh0 + 40;

            var root = new Panel { Dock = DockStyle.Fill, BackColor = Theme.Bg,
                Padding = compact ? new Padding(12, 6, 12, 6) : new Padding(14, 10, 14, 10) };

            var header = new Header { Dock = DockStyle.Top, Font = Font,
                Height = compact ? Font.Height * 2 + 24 : Font.Height * 3 + 26,
                Text = AppTitle, Sub = "국사편찬위원회 사료조사실 · 전자사료관 업로드용",
                Corner = "v" + AppVersion + "  ·  만든이 BYC" };

            // 위쪽 버튼 줄
            var top = new FlowLayoutPanel { Dock = DockStyle.Top, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
                WrapContents = false, Padding = new Padding(0, compact ? 4 : 8, 0, compact ? 4 : 8) };
            btnAddFolder = Btn("폴더 추가", (s, e) => AddFolderDialog());
            btnAddFiles = Btn("파일 추가", (s, e) => AddFilesDialog());
            btnRemove = Btn("선택 삭제", (s, e) => RemoveSelected()).Style(Theme.Gray, Theme.GrayText, Color.Empty);
            btnClear = Btn("모두 지우기", (s, e) => ClearAll()).Style(Theme.Gray, Theme.GrayText, Color.Empty);
            chkSub = new CheckBox { Text = "하위 폴더도 포함", AutoSize = true, Anchor = AnchorStyles.Left, Margin = new Padding(14, 3, 3, 3) };
            tip.SetToolTip(chkSub, "폴더를 추가할 때 그 안의 하위 폴더까지 모두 넣습니다.\n결과도 같은 폴더 구조로 저장됩니다.");
            lblCount = new Label { AutoSize = true, Anchor = AnchorStyles.Left, Margin = new Padding(14, 3, 3, 3), ForeColor = Theme.SubText };
            top.Controls.AddRange(new Control[] { btnAddFolder, btnAddFiles, btnRemove, btnClear, chkSub, lblCount });

            // 파일 목록 (가상 목록: 파일이 몇 만 개여도 느려지지 않게)
            var listCard = new Card { Dock = DockStyle.Fill, Padding = new Padding(8), Font = Font };
            list = new ListView { Dock = DockStyle.Fill, View = View.Details, FullRowSelect = true, GridLines = false,
                AllowDrop = true, HideSelection = false, BorderStyle = BorderStyle.None, OwnerDraw = true,
                ShowItemToolTips = true, BackColor = Theme.Card, ForeColor = Theme.Text, VirtualMode = true };
            float k = Font.Height / 15f;
            list.Columns.Add("파일", (int)(260 * k));
            list.Columns.Add("원본 용량", (int)(90 * k), HorizontalAlignment.Right);
            list.Columns.Add("결과 용량", (int)(90 * k), HorizontalAlignment.Right);
            list.Columns.Add("결과 해상도", (int)(110 * k), HorizontalAlignment.Right);
            list.Columns.Add("처리 내용", (int)(360 * k));
            headFont = new Font(Font, FontStyle.Bold);
            list.DrawColumnHeader += DrawHeader;
            list.DrawItem += (s, e) => { e.DrawDefault = true; };
            list.DrawSubItem += (s, e) => { e.DrawDefault = true; };
            list.RetrieveVirtualItem += RetrieveItem;
            list.Resize += (s, e) => FitLastColumn();
            list.DragEnter += OnDragEnter; list.DragDrop += OnDragDrop;
            list.KeyDown += (s, e) =>
            {
                if (e.KeyCode == Keys.Delete) RemoveSelected();
                else if (e.Control && e.KeyCode == Keys.A) { for (int i = 0; i < items.Count; i++) list.SelectedIndices.Add(i); }
            };
            lblDrop = new DropZone { Dock = DockStyle.Fill, Font = Font, BackColor = Theme.Card };
            lblDrop.DragEnter += (s, e) => { OnDragEnter(s, e); lblDrop.Hot = true; lblDrop.Invalidate(); };
            lblDrop.DragDrop += (s, e) => { lblDrop.Hot = false; lblDrop.Invalidate(); OnDragDrop(s, e); };
            lblDrop.DragLeave += (s, e) => { lblDrop.Hot = false; lblDrop.Invalidate(); };
            lblDrop.Click += (s, e) => AddFolderDialog();
            listCard.Controls.Add(lblDrop); listCard.Controls.Add(list);
            AllowDrop = true; DragEnter += OnDragEnter; DragDrop += OnDragDrop;

            // 설정
            numKb = Num(50, 20000, 50, 500, 90);
            numQ = Num(60, 95, 1, 85, 70);
            numKb.ValueChanged += (s, e) => { UpdateOutLabel(); UpdateCount(); };
            tip.SetToolTip(numKb, "모든 결과 파일이 이 용량보다 작아집니다.\n(윈도우 탐색기에서는 약 2% 작게 표시됩니다)");
            tip.SetToolTip(numQ, "먼저 원본 해상도 그대로 화질만 낮춰 보고,\n이 화질까지 낮춰도 넘치면 그때 해상도를 줄입니다.\n고문서 글씨 판독용이면 85 권장, 해상도를 더 살리려면 80.");
            chkKeep = new CheckBox { Text = "기준보다 작은 사진은 그대로 복사", AutoSize = true, Anchor = AnchorStyles.Left, Margin = new Padding(28, 3, 3, 3) };
            tip.SetToolTip(chkKeep, "이미 기준 용량보다 작은 사진은 다시 저장하지 않고 원본 그대로 복사합니다.\n(단, '같은 폴더는 같은 비율로'가 켜져 있고 그 폴더를 줄여야 하면 크기를 맞추려고 함께 줄입니다)");
            var row1 = Row(Lbl("사진 최대 용량"), numKb, Lbl("KB 미만", true), Lbl("        화질 하한"), numQ, Lbl("(60~95, 권장 85)", false, true), chkKeep);

            numPdf = Num(1, 2000, 10, 300, 90);
            numPdfPage = Num(50, 20000, 50, 500, 90);
            rbPdfFile = new RadioButton { Text = "파일 전체", AutoSize = true, Checked = true, Anchor = AnchorStyles.Left };
            rbPdfPage = new RadioButton { Text = "페이지당", AutoSize = true, Anchor = AnchorStyles.Left, Margin = new Padding(24, 3, 3, 3) };
            numPdf.ValueChanged += (s, e) => UpdateCount();
            numPdfPage.ValueChanged += (s, e) => UpdateCount();
            rbPdfFile.CheckedChanged += (s, e) => UpdateCount();
            tip.SetToolTip(numPdf, "PDF 한 파일 전체가 이 용량보다 작아집니다.\n이미 작은 PDF는 그대로 복사합니다.\n(윈도우 탐색기에서는 약 5% 작게 표시됩니다)");
            tip.SetToolTip(numPdfPage, "PDF의 각 쪽(그 쪽의 스캔 이미지 + 글자층 등)이 이 용량보다 작아집니다.\n파일 전체 용량은 쪽수만큼 커질 수 있습니다.\n모든 쪽이 이미 기준 미만이면 그대로 복사합니다.");
            var row2 = Row(Lbl("PDF 기준"), rbPdfFile, numPdf, Lbl("MB 미만", true), rbPdfPage, numPdfPage, Lbl("KB 미만", true));

            chkMinEdge = new CheckBox { Text = "최소 해상도: 긴 변", AutoSize = true, Anchor = AnchorStyles.Left };
            numMinEdge = Num(300, 10000, 100, 1500, 80);
            chkStrip = new CheckBox { Text = "위치정보(GPS)·촬영정보 지우기", AutoSize = true, Checked = false, Anchor = AnchorStyles.Left, Margin = new Padding(28, 3, 3, 3) };
            tip.SetToolTip(chkMinEdge, "글씨를 읽을 수 없을 만큼 작아지지 않도록, 긴 변을 이 크기 아래로는 줄이지 않아요.\n그래도 용량이 넘치면 화질을 조금 더 낮춰 보고,\n끝내 안 되면 기준을 넘긴 채 저장하고 주황색으로 알려드려요.\n(원본이 이보다 작으면 원본 크기 그대로)");
            tip.SetToolTip(numMinEdge, "긴 변 픽셀 수 (예: 1500이면 A4 세로 기준 약 180dpi)");
            tip.SetToolTip(chkStrip, "스마트폰 사진 등에 들어 있는 촬영 위치(GPS), 기기, 촬영 시각 정보를 지워요.\n'그대로 복사'하는 사진도 정보만 지우느라 시간이 조금 더 걸립니다.\n스캔한 사료 사진이면 꺼 두셔도 됩니다. (다시 저장하는 사진은 원래부터 이런 정보가 남지 않아요)");
            var row3 = Row(chkMinEdge, numMinEdge, Lbl("픽셀 아래로는 줄이지 않기"), chkStrip);

            chkUniform = new CheckBox { Text = "같은 폴더 사진은 같은 비율로 줄이기 (책 쪽 크기 맞춤)", AutoSize = true, Anchor = AnchorStyles.Left };
            tip.SetToolTip(chkUniform, "책처럼 한 폴더에 든 사진들을 모두 같은 비율로 줄여서, 쪽마다 가로·세로 길이가 들쑥날쑥하지 않게 합니다.\n폴더에서 가장 무거운 쪽 몇 장으로 비율을 정한 뒤 모든 쪽에 똑같이 적용해요.\n(쪽마다 따로 맞추지 않아서 속도도 훨씬 빨라집니다)\n폴더 안에 기준을 넘는 사진이 하나도 없으면 손대지 않습니다.");
            chkSkip = new CheckBox { Text = "이미 변환한 파일은 건너뛰기 (중지한 작업 이어서 하기)", AutoSize = true, Anchor = AnchorStyles.Left, Margin = new Padding(28, 3, 3, 3) };
            tip.SetToolTip(chkSkip, "저장 위치에 이 프로그램이 이미 만들어 둔 결과 파일이 있으면 다시 변환하지 않고 건너뜁니다.\n중지했던 작업을 같은 설정으로 다시 시작하면 남은 파일만 이어서 변환해요.");
            var row4 = Row(chkUniform, chkSkip);

            var setCard = Group("설정", "PDF는 한 파일로 유지하고 안의 스캔 이미지만 다시 압축해요 (글자층·책갈피 그대로)", row1, row2, row3, row4);

            // 저장 위치
            rbInside = new RadioButton { AutoSize = true, Checked = true, Anchor = AnchorStyles.Left };
            rbCustom = new RadioButton { Text = "지정한 폴더에 폴더째 저장:", AutoSize = true, Anchor = AnchorStyles.Left };
            txtOut = new TextBox { Width = (int)(420 * k), Anchor = AnchorStyles.Left };
            btnOutBrowse = Btn("찾기…", (s, e) => BrowseOut()).Style(Theme.Lilac, Theme.LilacText, Color.Empty);
            chkOpen = new CheckBox { Text = "끝나면 결과 폴더 열기", AutoSize = true, Anchor = AnchorStyles.Left, Margin = new Padding(28, 3, 3, 3) };
            txtOut.TextChanged += (s, e) => { if (txtOut.Text.Length > 0 && !rbCustom.Checked) rbCustom.Checked = true; UpdateExample(); };
            // 두 선택지가 서로 다른 줄(상자)에 있어서 윈도우가 자동으로 하나만 고르게 해 주지 않음 → 직접 맞춤
            rbInside.CheckedChanged += (s, e) => { if (rbInside.Checked) rbCustom.Checked = false; UpdateExample(); };
            rbCustom.CheckedChanged += (s, e) => { if (rbCustom.Checked) rbInside.Checked = false; UpdateExample(); };
            rbInside.Click += (s, e) => { rbInside.Checked = true; };
            rbCustom.Click += (s, e) => { rbCustom.Checked = true; };
            lblOutEx = new Label { AutoSize = false, AutoEllipsis = true, Width = (int)(860 * k), Height = Font.Height + 4, ForeColor = Theme.SubText };
            var outCard = Group("저장 위치", "원래 폴더 이름 그대로 담아서 저장해요 · 원본 파일은 절대 바뀌지 않아요",
                Row(rbInside, chkOpen), Row(rbCustom, txtOut, btnOutBrowse), lblOutEx);

            // 맨 아래: 진행 상황 + 시작/중지 (화면이 작아도 항상 보이도록 가장 먼저 자리를 잡음)
            int fh = Font.Height;
            var action = new Panel { Dock = DockStyle.Bottom, BackColor = Theme.Bg };
            var btnBox = new Panel { Dock = DockStyle.Right, Width = fh * 16, Padding = new Padding(10, 0, 0, 0) };
            btnStart = new RoundButton { Text = "변환 시작", Dock = DockStyle.Fill, Font = new Font(Font.FontFamily, 10.5f, FontStyle.Bold) }
                .Style(Theme.Pink, Color.White, Theme.PinkHover);
            btnStart.Click += (s, e) => Start();
            btnStop = new RoundButton { Text = "중지", Dock = DockStyle.Right, Width = fh * 5, Enabled = false, Font = new Font(Font, FontStyle.Bold) }
                .Style(Theme.Gray, Theme.GrayText, Color.Empty);
            btnStop.Click += (s, e) => StopClicked();
            var gap = new Panel { Dock = DockStyle.Right, Width = 8 };
            btnBox.Controls.Add(btnStart); btnBox.Controls.Add(gap); btnBox.Controls.Add(btnStop);
            var info = new Panel { Dock = DockStyle.Fill };
            lblStatus = new TextLine { Dock = DockStyle.Top, Height = (int)(fh * 1.5) + 4,
                Font = new Font(Font.FontFamily, 10.5f, FontStyle.Bold), ForeColor = Theme.Text,
                Text = "준비됐어요! 파일을 넣어주세요" };
            var barHost = new Panel { Dock = DockStyle.Top, Height = Math.Max(14, fh), Padding = new Padding(0, 2, 0, 2) };
            bar = new CuteProgress { Dock = DockStyle.Fill, Font = Font };
            barHost.Controls.Add(bar);
            lblSub = new TextLine { Dock = DockStyle.Top, Height = fh + 8, ForeColor = Theme.SubText, Text = "" };
            info.Controls.Add(lblSub); info.Controls.Add(barHost); info.Controls.Add(lblStatus);
            action.Height = lblStatus.Height + barHost.Height + lblSub.Height + (compact ? 6 : 12);
            action.Padding = new Padding(0, compact ? 4 : 8, 0, 0);
            btnBox.Padding = new Padding(10, 4, 0, 4);
            action.Controls.Add(info); action.Controls.Add(btnBox);

            // 쌓는 순서: Fill 먼저 넣고, Bottom/Top 은 나중에 넣은 것이 바깥쪽
            root.Controls.Add(listCard);
            root.Controls.Add(Spacer());
            root.Controls.Add(setCard);
            root.Controls.Add(Spacer());
            root.Controls.Add(outCard);
            root.Controls.Add(action);
            root.Controls.Add(top);
            root.Controls.Add(header);
            Controls.Add(root);
            fixedHeight = header.Height + top.GetPreferredSize(new Size(4000, 0)).Height + setCard.Height + outCard.Height + action.Height
                + 2 * (compact ? 5 : 8) + root.Padding.Vertical + listCard.Padding.Vertical;
            ResumeLayout(true);
        }

        NumericUpDown Num(int min, int max, int inc, int val, int w)
        {
            return new NumericUpDown { Minimum = min, Maximum = max, Increment = inc, Value = val,
                Width = (int)(w * Font.Height / 15f), Anchor = AnchorStyles.Left };
        }
        Panel Spacer() { return new Panel { Dock = DockStyle.Bottom, Height = compact ? 5 : 8 }; }
        static FlowLayoutPanel Row(params Control[] cs)
        {
            var p = new FlowLayoutPanel { AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink, WrapContents = false, Margin = new Padding(0) };
            p.Controls.AddRange(cs); return p;
        }
        Card Group(string title, string note, params Control[] rows)
        {
            var c = new Card { Title = title, Note = note, Dock = DockStyle.Bottom, Font = Font };
            c.Padding = new Padding(14, c.TitleHeight + (compact ? 0 : 2), 14, compact ? 4 : 8);
            var flow = new FlowLayoutPanel { Dock = DockStyle.Fill, FlowDirection = FlowDirection.TopDown, WrapContents = false, BackColor = Theme.Card };
            foreach (var r in rows) { r.Margin = new Padding(3, compact ? 1 : 3, 3, compact ? 1 : 3); flow.Controls.Add(r); }
            c.Controls.Add(flow);
            c.Height = flow.GetPreferredSize(new Size(2000, 0)).Height + c.Padding.Vertical + 4;
            return c;
        }
        Label Lbl(string text, bool bold = false, bool gray = false)
        {
            return new Label { Text = text, AutoSize = true, Anchor = AnchorStyles.Left,
                Font = bold ? new Font(Font, FontStyle.Bold) : Font, ForeColor = gray ? Theme.SubText : Theme.Text };
        }
        RoundButton Btn(string text, EventHandler onClick)
        {
            var b = new RoundButton { Text = text, AutoSize = true, Font = Font, Margin = new Padding(0, 0, 6, 0) };
            b.MinimumSize = new Size(Font.Height * 6, compact ? Font.Height * 2 : Font.Height * 2 + 6);
            b.Click += onClick; return b;
        }

        void DrawHeader(object s, DrawListViewColumnHeaderEventArgs e)
        {
            using (var br = new SolidBrush(Theme.HeadRow)) e.Graphics.FillRectangle(br, e.Bounds);
            using (var p = new Pen(Color.White, 1f)) e.Graphics.DrawLine(p, e.Bounds.Right - 1, e.Bounds.Top + 4, e.Bounds.Right - 1, e.Bounds.Bottom - 4);
            var r = new Rectangle(e.Bounds.X + 6, e.Bounds.Y, e.Bounds.Width - 12, e.Bounds.Height);
            var al = e.Header.TextAlign == HorizontalAlignment.Right ? TextFormatFlags.Right : TextFormatFlags.Left;
            TextRenderer.DrawText(e.Graphics, e.Header.Text, headFont, r, Theme.Text, al | TextFormatFlags.VerticalCenter | TextFormatFlags.EndEllipsis);
        }
        void FitLastColumn()
        {
            if (list.Columns.Count < 5) return;
            int used = 0; for (int i = 0; i < list.Columns.Count - 1; i++) used += list.Columns[i].Width;
            int w = list.ClientSize.Width - used - 2;
            if (w > 120) list.Columns[list.Columns.Count - 1].Width = w;
        }

        void RetrieveItem(object s, RetrieveVirtualItemEventArgs e)
        {
            if (e.ItemIndex < 0 || e.ItemIndex >= items.Count) { e.Item = new ListViewItem(new[] { "", "", "", "", "" }); return; }
            var it = items[e.ItemIndex];
            var lvi = new ListViewItem(new[] { it.Rel, FmtSize(it.Size), it.OutSize, it.OutRes, it.Note });
            lvi.ForeColor = it.Fore;
            lvi.BackColor = (e.ItemIndex % 2 == 1) ? Theme.RowAlt : Theme.Card;
            if (!string.IsNullOrEmpty(it.Tip)) lvi.ToolTipText = it.Tip;
            e.Item = lvi;
        }

        // ------------------------------------------------------------------ 파일 넣기
        void UpdateOutLabel()
        {
            rbInside.Text = string.Format("원본 폴더가 있는 곳에 \"{0}{1}KB\" 폴더를 만들어, 그 안에 폴더째 저장", OutPrefix, numKb.Value);
            UpdateExample();
        }
        long LimitFor(Item it)
        {
            if (!it.IsPdf) return (long)numKb.Value * 1000;
            if (!rbPdfPage.Checked) return (long)numPdf.Value * 1000 * 1000;
            return long.MaxValue;
        }
        string OutRoot(Item it, string custom)
        {
            return custom ?? Path.Combine(it.BaseDir, OutPrefix + numKb.Value.ToString() + "KB");
        }
        void UpdateExample()
        {
            if (lblOutEx == null) return;
            var it = items.FirstOrDefault();
            string custom = rbCustom.Checked && txtOut.Text.Trim().Length > 0 ? txtOut.Text.Trim() : null;
            if (it == null || (rbCustom.Checked && custom == null))
            {
                lblOutEx.Text = "예)  D:\\자료\\고문서A\\0001.jpg  →  " + (!rbCustom.Checked
                    ? string.Format("D:\\자료\\{0}{1}KB\\고문서A\\0001.jpg", OutPrefix, numKb.Value) : "지정폴더\\고문서A\\0001.jpg");
                return;
            }
            lblOutEx.Text = "예)  " + it.FullPath + "  →  " + Path.Combine(OutRoot(it, custom), it.Rel);
        }
        void UpdateCount()
        {
            UpdateExample();
            long sum = 0, over = 0;
            foreach (var i in items) { sum += i.Size; if (i.Size >= LimitFor(i)) over++; }
            lblCount.Text = items.Count == 0 ? "" : string.Format("{0:N0}개 파일 · 합계 {1} · 기준 초과 {2:N0}개", items.Count, FmtSize(sum), over);
            lblDrop.Visible = items.Count == 0;
            list.Visible = items.Count > 0;
            if (!running && lblStatus != null && (lblStatus.Text.StartsWith("준비됐어요") || lblStatus.Text.Length == 0))
                lblStatus.Text = items.Count == 0 ? "준비됐어요! 파일을 넣어주세요" : "준비됐어요! [변환 시작]을 누르세요";
        }
        void AddFolderDialog()
        {
            if (running) return;
            using (var d = new FolderBrowserDialog { Description = "이미지가 들어 있는 폴더를 선택하세요" })
                if (d.ShowDialog(this) == DialogResult.OK) AddPaths(new[] { d.SelectedPath });
        }
        void AddFilesDialog()
        {
            if (running) return;
            using (var d = new OpenFileDialog { Title = "이미지 파일 선택", Multiselect = true,
                Filter = "이미지·PDF|*.jpg;*.jpeg;*.png;*.tif;*.tiff;*.bmp;*.gif;*.pdf|모든 파일|*.*" })
                if (d.ShowDialog(this) == DialogResult.OK) AddPaths(d.FileNames);
        }
        void OnDragEnter(object s, DragEventArgs e)
        {
            e.Effect = !running && e.Data.GetDataPresent(DataFormats.FileDrop) ? DragDropEffects.Copy : DragDropEffects.None;
        }
        void OnDragDrop(object s, DragEventArgs e)
        {
            if (running) return;
            var paths = e.Data.GetData(DataFormats.FileDrop) as string[];
            if (paths != null) BeginInvoke(new Action(() => AddPaths(paths)));
        }
        void AddPaths(IEnumerable<string> paths)
        {
            Cursor = Cursors.WaitCursor;
            var added = new List<Item>();
            try
            {
                foreach (var p in paths)
                {
                    if (Directory.Exists(p))
                    {
                        string bd = ParentOr(Path.GetFullPath(p));
                        foreach (var f in EnumerateImages(p, chkSub.Checked)) TryAdd(f, bd, added);
                    }
                    else if (File.Exists(p) && ImageFitter.IsSupported(p))
                        TryAdd(p, ParentOr(Path.GetDirectoryName(Path.GetFullPath(p))), added);
                }
            }
            finally { Cursor = Cursors.Default; }
            items.AddRange(added);
            ResetRows(false);
            UpdateCount();
            if (added.Count == 0)
                MessageBox.Show(this, "추가할 파일이 없습니다.\n(지원 형식: JPG, PNG, TIF, BMP, GIF, PDF)" +
                    (chkSub.Checked ? "" : "\n\n하위 폴더에 이미지가 있다면 '하위 폴더 포함'을 체크하세요."), AppTitle,
                    MessageBoxButtons.OK, MessageBoxIcon.Information);
        }
        static string ParentOr(string dir)
        {
            var d = new DirectoryInfo(dir);
            return d.Parent == null ? d.FullName : d.Parent.FullName;
        }
        void TryAdd(string file, string baseDir, List<Item> into)
        {
            string full = Path.GetFullPath(file);
            if (!seen.Add(full)) return;
            string rel = full.Substring(Path.GetFullPath(baseDir).TrimEnd('\\', '/').Length).TrimStart('\\', '/');
            long size = 0; try { size = new FileInfo(full).Length; } catch { }
            into.Add(new Item { FullPath = full, BaseDir = baseDir, Rel = rel, Size = size, IsPdf = ImageFitter.IsPdf(full) });
        }
        static IEnumerable<string> EnumerateImages(string dir, bool recursive)
        {
            List<string> files;
            try
            {
                files = Directory.GetFiles(dir).Where(ImageFitter.IsSupported)
                    .OrderBy(f => Path.GetFileName(f), StringComparer.CurrentCultureIgnoreCase).ToList();
            }
            catch { files = new List<string>(); }
            foreach (var f in files) yield return f;
            if (!recursive) yield break;
            string[] subs;
            try { subs = Directory.GetDirectories(dir).OrderBy(x => x, StringComparer.CurrentCultureIgnoreCase).ToArray(); }
            catch { subs = new string[0]; }
            foreach (var d in subs)
            {
                if (Path.GetFileName(d).StartsWith(OutPrefix)) continue;
                foreach (var f in EnumerateImages(d, true)) yield return f;
            }
        }
        void RemoveSelected()
        {
            if (running) return;
            var idx = list.SelectedIndices.Cast<int>().OrderByDescending(i => i).ToList();
            if (idx.Count == 0) return;
            list.SelectedIndices.Clear();
            foreach (int i in idx) { seen.Remove(items[i].FullPath); items.RemoveAt(i); }
            ResetRows(false); UpdateCount();
        }
        void ClearAll()
        {
            if (running) return;
            list.SelectedIndices.Clear();
            items.Clear(); seen.Clear();
            ResetRows(false); UpdateCount();
            lblStatus.Text = "준비됐어요! 파일을 넣어주세요"; lblSub.Text = ""; bar.Value = 0;
        }
        void ResetRows(bool clearResults)
        {
            if (clearResults)
                foreach (var it in items) { it.OutSize = ""; it.OutRes = ""; it.Note = "대기"; it.Tip = null; it.Fore = Theme.Text; }
            list.VirtualListSize = items.Count;
            list.Invalidate();
        }
        void BrowseOut()
        {
            using (var d = new FolderBrowserDialog { Description = "결과를 저장할 폴더를 선택하세요" })
            {
                if (txtOut.Text.Trim().Length > 0 && Directory.Exists(txtOut.Text.Trim())) d.SelectedPath = txtOut.Text.Trim();
                if (d.ShowDialog(this) == DialogResult.OK) { txtOut.Text = d.SelectedPath; rbCustom.Checked = true; }
            }
        }

        // ------------------------------------------------------------------ 변환
        void Start()
        {
            if (running) return;
            if (items.Count == 0)
            {
                MessageBox.Show(this, "먼저 이미지 파일이나 폴더를 추가하세요.", AppTitle, MessageBoxButtons.OK, MessageBoxIcon.Information);
                return;
            }
            var st = new RunState
            {
                MaxBytes = (long)numKb.Value * 1000, MinQ = (int)numQ.Value, PdfPerPage = rbPdfPage.Checked,
                MinEdge = chkMinEdge.Checked ? (int)numMinEdge.Value : 0, Strip = chkStrip.Checked, Keep = chkKeep.Checked,
                UniformOn = chkUniform.Checked, SkipOn = chkSkip.Checked
            };
            st.PdfMaxBytes = st.PdfPerPage ? (long)numPdfPage.Value * 1000 : (long)numPdf.Value * 1000 * 1000;
            if (rbCustom.Checked)
            {
                st.Custom = txtOut.Text.Trim();
                if (st.Custom.Length == 0)
                {
                    MessageBox.Show(this, "저장할 폴더를 지정하세요.", AppTitle, MessageBoxButtons.OK, MessageBoxIcon.Warning);
                    return;
                }
            }
            var jobs = new List<Job>();
            var taken = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
            // 같은 비율로 줄일 수도 있는 폴더(기준을 넘는 사진이 있는 폴더)는 결과를 모두 JPG 이름으로
            var bigFolders = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
            if (st.UniformOn)
                foreach (var it in items)
                    if (!it.IsPdf && it.Size >= st.MaxBytes) bigFolders.Add(Path.GetDirectoryName(it.FullPath) ?? "");
            int n = 0;
            foreach (var it in items)
            {
                string root = OutRoot(it, st.Custom);
                bool copy = !it.IsPdf ? (st.Keep && it.Size < st.MaxBytes) : (!st.PdfPerPage && it.Size < st.PdfMaxBytes);
                string dst = Path.Combine(root, it.Rel);
                bool maybeU = !it.IsPdf && bigFolders.Contains(Path.GetDirectoryName(it.FullPath) ?? "");
                if ((!copy || maybeU) && !it.IsPdf) dst = Path.ChangeExtension(dst, ".jpg");
                dst = Unique(dst, taken);
                jobs.Add(new Job { Item = it, Dst = dst, Root = root, Copy = copy, Index = n++,
                    Folder = Path.GetDirectoryName(it.FullPath) ?? "" });
            }
            var clash = jobs.FirstOrDefault(j => string.Equals(Path.GetDirectoryName(j.Dst), Path.GetDirectoryName(j.Item.FullPath), StringComparison.OrdinalIgnoreCase));
            if (clash != null)
            {
                MessageBox.Show(this, "지정한 폴더에 저장하면 결과가 원본과 같은 폴더에 들어가\n원본을 덮어쓸 위험이 있습니다.\n\n" +
                    Path.GetDirectoryName(clash.Item.FullPath) + "\n\n다른 폴더를 지정하세요.", AppTitle, MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }
            SaveSettings();
            ResetRows(true);
            st.Jobs = jobs; st.Total = jobs.Count; st.Sw = Stopwatch.StartNew(); st.StartAt = DateTime.Now;
            run = st;
            cts = new CancellationTokenSource();
            SetRunning(true);
            bar.Maximum = Math.Max(1, st.Total); bar.Value = 0;
            lblStatus.Text = string.Format("변환 준비 중… 0 / {0:N0}", st.Total);
            lblSub.Text = "";
            uiTimer.Start();
            var token = cts.Token;
            var th = new Thread(() => Worker(st, token)) { IsBackground = true, Name = "convert" };
            th.Start();
        }

        void StopClicked()
        {
            if (!running || cts == null) return;
            if (cts.IsCancellationRequested) return;
            cts.Cancel();
            btnStop.Enabled = false;
            lblStatus.Text = "중지하는 중… (지금 처리 중인 파일까지만 마칠게요)";
        }

        static int WorkerCount()
        {
            int cores = Environment.ProcessorCount;
            int w = Math.Max(1, cores - 1);
            long freeMb = FreeMemoryMb();
            if (freeMb > 0) w = Math.Min(w, (int)Math.Max(1, (freeMb - 800) / 700));
            return Math.Max(1, Math.Min(8, w));
        }

        [StructLayout(LayoutKind.Sequential)]
        class MEMORYSTATUSEX
        {
            public uint dwLength = (uint)Marshal.SizeOf(typeof(MEMORYSTATUSEX));
            public uint dwMemoryLoad; public ulong ullTotalPhys, ullAvailPhys, ullTotalPageFile, ullAvailPageFile, ullTotalVirtual, ullAvailVirtual, ullAvailExtendedVirtual;
        }
        [DllImport("kernel32.dll", SetLastError = true)]
        static extern bool GlobalMemoryStatusEx([In, Out] MEMORYSTATUSEX m);
        static long FreeMemoryMb()
        {
            try { var m = new MEMORYSTATUSEX(); if (GlobalMemoryStatusEx(m)) return (long)(m.ullAvailPhys / (1024 * 1024)); } catch { }
            return -1;
        }

        void Worker(RunState st, CancellationToken token)
        {
            try
            {
                int workers = WorkerCount();
                var po = new ParallelOptions { MaxDegreeOfParallelism = workers, CancellationToken = token };

                // 1) 이미 변환된 파일 건너뛰기
                if (st.SkipOn)
                    foreach (var j in st.Jobs)
                        if (AlreadyDone(j)) { j.State = JobState.Skipped; Interlocked.Increment(ref st.Done); }

                // 2) 같은 폴더 같은 비율: 폴더마다 기준 비율 정하기
                var ratios = new Dictionary<string, double>(StringComparer.OrdinalIgnoreCase);
                if (st.UniformOn)
                {
                    var groups = st.Jobs.Where(j => !j.Item.IsPdf).GroupBy(j => j.Folder, StringComparer.OrdinalIgnoreCase)
                        .Where(g => g.Any(j => j.State == JobState.Waiting))
                        .Where(g => g.Max(j => j.Item.Size) >= st.MaxBytes).ToList();
                    var samples = new List<Tuple<string, Job>>();
                    foreach (var g in groups)
                        foreach (var j in g.OrderByDescending(x => x.Item.Size).Take(4)) samples.Add(Tuple.Create(g.Key, j));
                    var found = new Dictionary<string, double>(StringComparer.OrdinalIgnoreCase);
                    object lk = new object();
                    int sdone = 0;
                    st.Phase = string.Format("책 크기 맞추는 중… 폴더 {0:N0}곳의 기준 쪽을 살펴보고 있어요", groups.Count);
                    try
                    {
                        Parallel.ForEach(samples, po, sm =>
                        {
                            st.Current = sm.Item2.Item.Rel;
                            double r = SampleRatio(sm.Item2.Item.FullPath, st);
                            lock (lk)
                            {
                                double cur;
                                if (r > 0 && (!found.TryGetValue(sm.Item1, out cur) || r < cur)) found[sm.Item1] = r;
                            }
                            int d = Interlocked.Increment(ref sdone);
                            st.Phase = string.Format("책 크기 맞추는 중… 기준 쪽 {0}/{1}", d, samples.Count);
                        });
                    }
                    catch (OperationCanceledException) { }
                    foreach (var kv in found) if (kv.Value < 0.999) ratios[kv.Key] = kv.Value;
                    st.Phase = "";
                }

                // 3) 변환
                var todo = st.Jobs.Where(j => j.State == JobState.Waiting).ToList();
                int sinceGc = 0;
                if (!token.IsCancellationRequested)
                {
                    try
                    {
                        Parallel.ForEach(Partitioner.Create(todo, EnumerablePartitionerOptions.NoBuffering), po, job =>
                        {
                            if (token.IsCancellationRequested) return;
                            job.State = JobState.Running;
                            st.Current = job.Item.Rel;
                            RunJob(job, st, ratios, token);
                            if (job.Result == null) { job.State = JobState.Stopped; return; }
                            job.State = JobState.Done;
                            st.LastIndex = job.Index;
                            Interlocked.Increment(ref st.Done);
                            if (Interlocked.Increment(ref sinceGc) % 150 == 0)
                            {
                                CompactMemory();
                            }
                        });
                    }
                    catch (OperationCanceledException) { }
                    catch (AggregateException ae)
                    {
                        if (!ae.Flatten().InnerExceptions.All(x => x is OperationCanceledException)) throw;
                    }
                }
            }
            catch (Exception ex)
            {
                BeginInvoke(new Action(() => MessageBox.Show(this, "변환 중 예기치 않은 오류가 났습니다.\n\n" + ex.Message, AppTitle, MessageBoxButtons.OK, MessageBoxIcon.Error)));
            }
            st.Sw.Stop();
            st.Stopped = token.IsCancellationRequested;
            st.Finished = true;
            try { BeginInvoke(new Action(() => Finish(st))); } catch { }
        }

        // 오래 돌릴 때 큰 메모리 조각이 쌓여 느려지지 않도록 가끔 정리 (.NET 4.5.1 이상에서만 압축)
        static void CompactMemory()
        {
            try
            {
                var p = typeof(System.Runtime.GCSettings).GetProperty("LargeObjectHeapCompactionMode");
                if (p != null) p.SetValue(null, Enum.ToObject(p.PropertyType, 2), null);
            }
            catch { }
            GC.Collect();
        }

        static bool AlreadyDone(Job j)
        {
            try
            {
                var d = new FileInfo(j.Dst); if (!d.Exists || d.Length == 0) return false;
                var s = new FileInfo(j.Item.FullPath);
                // 이 프로그램은 결과 파일의 수정 시각을 원본과 같게 맞춰 둠 → 다 쓴 파일인지 확인하는 표시
                return Math.Abs((d.LastWriteTimeUtc - s.LastWriteTimeUtc).TotalSeconds) < 2.5;
            }
            catch { return false; }
        }

        static double SampleRatio(string path, RunState st)
        {
            try
            {
                byte[] bytes = File.ReadAllBytes(path);
                if (ImageFitter.IsTiff(path) && ImageFitter.FrameCount(bytes) > 1) return -1;
                using (var bmp = ImageFitter.LoadFrame(bytes, 0))
                {
                    int q, flag; Size sz;
                    ImageFitter.Fit(bmp, st.MaxBytes, st.MinQ, 95, st.MinEdge, out q, out sz, out flag);
                    if (sz.Width <= 0 || bmp.Width <= 0) return -1;
                    return Math.Max(sz.Width / (double)bmp.Width, sz.Height / (double)bmp.Height);
                }
            }
            catch { return -1; }
        }

        void RunJob(Job job, RunState st, Dictionary<string, double> ratios, CancellationToken token)
        {
            var it = job.Item;
            if (it.IsPdf)
            {
                bool gated = !job.Copy;
                try
                {
                    if (gated) pdfGate.Wait(token);
                }
                catch (OperationCanceledException) { return; }
                try
                {
                    job.Result = PdfShrinker.Process(it.FullPath, job.Dst, st.PdfMaxBytes, st.PdfPerPage, st.MinQ, 95, job.Copy,
                        msg => { it.Note = msg; }, token, st.MinEdge);
                }
                catch (OperationCanceledException) { job.Result = null; }
                finally { if (gated) pdfGate.Release(); }
                return;
            }
            double ratio;
            if (ratios.TryGetValue(job.Folder, out ratio))
            {
                var r = ProcessUniform(job, st, ratio);
                if (r != null) { job.Result = r; return; }
            }
            bool copy = job.Copy;
            // 결과 이름을 JPG로 정해 두었는데 원본이 JPG가 아니면 복사 대신 JPG로 저장
            if (copy && !ImageFitter.IsJpeg(it.FullPath) && string.Equals(Path.GetExtension(job.Dst), ".jpg", StringComparison.OrdinalIgnoreCase)
                && !string.Equals(Path.GetExtension(it.FullPath), ".jpg", StringComparison.OrdinalIgnoreCase)) copy = false;
            job.Result = ImageFitter.Process(it.FullPath, job.Dst, st.MaxBytes, st.MinQ, 95, copy, st.MinEdge, st.Strip);
        }

        // 같은 폴더 같은 비율로 줄이기. null 이면 보통 방식으로 처리
        static FitResult ProcessUniform(Job job, RunState st, double ratio)
        {
            string src = job.Item.FullPath, dst = job.Dst;
            var r = new FitResult { OutPath = dst };
            if (!string.Equals(Path.GetExtension(dst), ".jpg", StringComparison.OrdinalIgnoreCase)) return null;
            try
            {
                r.InBytes = new FileInfo(src).Length;
                byte[] bytes = File.ReadAllBytes(src);
                if (ImageFitter.IsTiff(src) && ImageFitter.FrameCount(bytes) > 1) return null;
                using (var bmp = ImageFitter.LoadFrame(bytes, 0))
                {
                    int L = Math.Max(bmp.Width, bmp.Height);
                    int E = (int)Math.Round(L * ratio);
                    int floor = st.MinEdge > 0 ? Math.Min(st.MinEdge, L) : 16;
                    if (E < floor) E = floor;
                    if (E >= L) return null;
                    r.OrigW = bmp.Width; r.OrigH = bmp.Height;
                    byte[] data; int q;
                    using (var small = ImageFitter.ResizeToEdge(bmp, E))
                    {
                        q = Math.Min(95, st.MinQ + 5);
                        data = ImageFitter.Encode(small, q);
                        if (data.LongLength >= st.MaxBytes && q != st.MinQ) { q = st.MinQ; data = ImageFitter.Encode(small, q); }
                        r.W = small.Width; r.H = small.Height;
                    }
                    if (data.LongLength >= st.MaxBytes)
                    {
                        // 이 쪽은 같은 비율로는 넘침 → 이 쪽만 따로 맞춤
                        int flag; Size sz;
                        data = ImageFitter.Fit(bmp, st.MaxBytes, st.MinQ, 95, st.MinEdge, out q, out sz, out flag);
                        r.W = sz.Width; r.H = sz.Height;
                        ImageFitter.ApplyFlag(r, flag, q, st.MinEdge);
                        if (r.Note == null) r.Note = "같은 비율로는 기준을 넘어 이 쪽만 조금 더 줄임";
                        job.UniformSolo = true;
                    }
                    Directory.CreateDirectory(Path.GetDirectoryName(dst));
                    File.WriteAllBytes(dst, data);
                    try { File.SetLastWriteTime(dst, File.GetLastWriteTime(src)); } catch { }
                    r.OutBytes = data.LongLength;
                    r.Quality = q;
                    r.Status = (r.W == r.OrigW && r.H == r.OrigH) ? FitStatus.QualityOnly : FitStatus.Downscaled;
                    job.Uniform = true;
                    return r;
                }
            }
            catch (OutOfMemoryException) { r.Status = FitStatus.Error; r.Error = "이미지를 읽을 수 없음 (손상되었거나 지원하지 않는 형식)"; return r; }
            catch (Exception ex) { r.Status = FitStatus.Error; r.Error = ex.Message; return r; }
        }

        // ------------------------------------------------------------------ 진행 표시 (0.3초마다)
        void Tick()
        {
            var st = run; if (st == null) return;
            int done = st.Done, total = st.Total;
            // 끝난 줄 표시 갱신 (보이는 줄만 다시 그림)
            foreach (var j in st.Jobs)
            {
                if (j.State == JobState.Done && j.Item.OutSize == "" && j.Result != null) ApplyResult(j);
                else if (j.State == JobState.Skipped && j.Item.Note != "이미 변환됨 → 건너뜀") MarkSkipped(j);
                else if (j.State == JobState.Running && j.Item.Note == "대기") j.Item.Note = "처리 중…";
            }
            list.Invalidate();
            if (st.LastIndex >= 0 && st.LastIndex < items.Count)
                try { list.EnsureVisible(st.LastIndex); } catch { }
            bar.Value = Math.Min(done, bar.Maximum);
            if (cts != null && cts.IsCancellationRequested) return;
            int pct = total == 0 ? 0 : (int)(100L * done / total);
            if (!string.IsNullOrEmpty(st.Phase))
            {
                lblStatus.Text = st.Phase;
                lblSub.Text = "걸린 시간 " + FmtTime(st.Sw.Elapsed) + (st.Current != "" ? "  ·  살펴보는 쪽: " + st.Current : "");
                return;
            }
            lblStatus.Text = string.Format("변환 중… {0:N0} / {1:N0}  ({2}%)", done, total, pct);
            string remain = "";
            int processed = st.Jobs.Count(j => j.State == JobState.Done);
            if (processed >= 3 && done < total)
            {
                double per = st.Sw.Elapsed.TotalSeconds / Math.Max(1, processed);
                remain = "남은 시간 약 " + FmtTime(TimeSpan.FromSeconds(per * (total - done))) + "  ·  ";
            }
            lblSub.Text = remain + "걸린 시간 " + FmtTime(st.Sw.Elapsed) + (st.Current != "" ? "  ·  처리 중: " + st.Current : "");
        }

        void MarkSkipped(Job j)
        {
            var it = j.Item;
            long len = 0; try { len = new FileInfo(j.Dst).Length; } catch { }
            it.OutSize = FmtSize(len); it.OutRes = "";
            it.Note = "이미 변환됨 → 건너뜀"; it.Fore = Theme.OkCopy; it.Tip = j.Dst;
        }

        void ApplyResult(Job job)
        {
            var r = job.Result; var it = job.Item;
            if (r.Status == FitStatus.Error)
            {
                it.Note = "오류: " + r.Error; it.Fore = Theme.Err; it.OutSize = "-"; it.Tip = it.Note; return;
            }
            it.OutSize = FmtSize(r.OutBytes);
            it.OutRes = !r.IsPdf ? (r.W > 0 ? string.Format("{0}×{1}", r.W, r.H) : "") : (r.Pages > 0 ? string.Format("{0}쪽", r.Pages) : "");
            string note; Color fore;
            if (r.IsPdf && r.Status == FitStatus.Copied && r.Over) { note = "줄일 수 있는 이미지는 이미 작아서 원본 그대로 저장"; fore = Theme.OkCopy; }
            else if (r.IsPdf && r.Status == FitStatus.Copied && r.PerPage) { note = "모든 쪽이 기준 미만 → 그대로 복사"; fore = Theme.OkCopy; }
            else if (r.IsPdf && r.Status != FitStatus.Copied)
            {
                string qs = r.QMin != r.QMax ? r.QMin + "~" + r.QMax : r.QMin.ToString();
                note = string.Format("PDF 이미지 {0}/{1}개 재압축", r.ImgChanged, r.ImgTotal) + (r.PerPage ? " · 쪽당 최대 " + FmtSize(r.MaxPageBytes) : "") +
                    " (화질 " + qs + (r.MinScalePct <= 0 || r.MinScalePct >= 100 ? ", 해상도 유지)" : string.Format(", 해상도 최소 {0}%)", r.MinScalePct));
                fore = r.MinScalePct <= 0 || r.MinScalePct >= 100 ? Theme.OkQuality : Theme.OkDown;
            }
            else if (r.IsMultiTiff)
            {
                it.OutRes = string.Format("{0}장", r.Pages);
                string qs = r.QMin != r.QMax ? r.QMin + "~" + r.QMax : r.QMin.ToString();
                note = string.Format("TIF {0}쪽 → JPG {1}장으로 나눠 저장 (장당 최대 {2}, 화질 {3})", r.Pages, r.Pages, FmtSize(r.MaxPageBytes), qs);
                fore = r.Status == FitStatus.Downscaled ? Theme.OkDown : Theme.OkQuality;
            }
            else if (r.Status == FitStatus.Copied)
            {
                note = r.MetaStripped ? "기준 미만 → 그대로 복사 (위치·촬영정보만 지움)" : "기준 미만 → 그대로 복사"; fore = Theme.OkCopy;
            }
            else if (r.Status == FitStatus.QualityOnly)
            {
                note = string.Format("원본 해상도 유지 (화질 {0})", r.Quality); fore = Theme.OkQuality;
            }
            else
            {
                int pct = (int)Math.Round(100.0 * r.W / Math.Max(1, r.OrigW));
                note = string.Format("해상도 {0}%로 축소 (화질 {1})", pct, r.Quality) + (job.Uniform && !job.UniformSolo ? " · 폴더 같은 비율" : "");
                fore = Theme.OkDown;
            }
            if (!r.IsPdf && r.Note != null)
            {
                note = (r.Over ? "⚠ " : "") + note + " · " + r.Note;
                if (r.Over) fore = Theme.Warn;
            }
            if (r.IsPdf && (r.PagesOver > 0 || r.Over) && r.Note != null)
            {
                note = "⚠ " + (r.PagesOver > 0 ? string.Format("{0}개 쪽 기준 초과 · ", r.PagesOver) : "") + r.Note + " · " + note;
                fore = Theme.Warn;
            }
            it.Note = note; it.Fore = fore; it.Tip = note;
        }

        void Finish(RunState st)
        {
            uiTimer.Stop();
            Tick();
            foreach (var j in st.Jobs)
            {
                if (j.State == JobState.Done && j.Result != null) ApplyResult(j);
                else if (j.State == JobState.Skipped) MarkSkipped(j);
                else if (j.State != JobState.Done) { j.Item.Note = st.Stopped ? "중지됨 (남음)" : "처리 안 됨"; j.Item.Fore = Theme.SubText; }
            }
            list.Invalidate();
            bar.Value = Math.Min(st.Done, bar.Maximum);

            var done = st.Jobs.Where(j => j.State == JobState.Done && j.Result != null).ToList();
            int copied = done.Count(j => j.Result.Status == FitStatus.Copied);
            int qual = done.Count(j => j.Result.Status == FitStatus.QualityOnly);
            int down = done.Count(j => j.Result.Status == FitStatus.Downscaled);
            int err = done.Count(j => j.Result.Status == FitStatus.Error);
            int warn = done.Count(j => j.Result.Status != FitStatus.Error && (j.Result.Over || j.Result.PagesOver > 0));
            int skipped = st.Jobs.Count(j => j.State == JobState.Skipped);
            int left = st.Total - done.Count - skipped;

            // 결과 폴더마다 처리결과 CSV + 작업 보고서
            string firstReport = null;
            foreach (var g in st.Jobs.GroupBy(j => j.Root, StringComparer.OrdinalIgnoreCase))
            {
                var gj = g.ToList();
                if (!gj.Any(j => j.State == JobState.Done || j.State == JobState.Skipped)) continue;
                WriteCsv(g.Key, gj.Where(j => j.State == JobState.Done && j.Result != null),
                    new HashSet<string>(gj.Where(j => j.State == JobState.Skipped).Select(j => j.Item.Rel), StringComparer.OrdinalIgnoreCase));
                string rp = WriteRunReport(g.Key, gj, st);
                if (firstReport == null) firstReport = rp;
            }

            string head = st.Stopped ? "중지됨" : "완료!";
            lblStatus.Text = string.Format("{0}  {1:N0} / {2:N0}개 끝 ({3})", head, done.Count + skipped, st.Total, FmtTime(st.Sw.Elapsed))
                + (left > 0 ? string.Format("  —  남은 파일 {0:N0}개", left) : "");
            lblSub.Text = string.Format("그대로 복사 {0:N0} · 화질만 조정 {1:N0} · 해상도 축소 {2:N0}", copied, qual, down)
                + (skipped > 0 ? string.Format(" · 이미 변환돼 건너뜀 {0:N0}", skipped) : "")
                + (err > 0 ? string.Format(" · 오류 {0}", err) : "") + (warn > 0 ? string.Format(" · 확인 필요 {0}", warn) : "");
            SetRunning(false);
            run = null;

            if (closeAfter) { SaveSettings(); BeginInvoke(new Action(Close)); return; }
            ShowReport(st, head, done.Count, copied, qual, down, skipped, err, warn, left, firstReport);

            if (!st.Stopped && chkOpen.Checked && (done.Count + skipped) > 0)
            {
                string open = st.Custom ?? st.Jobs[0].Root;
                try { Process.Start("explorer.exe", "\"" + open + "\""); } catch { }
            }
        }

        void ShowReport(RunState st, string head, int done, int copied, int qual, int down, int skipped, int err, int warn, int left, string reportPath)
        {
            using (var f = new Form())
            {
                f.Text = AppTitle + " — " + (st.Stopped ? "중지 보고" : "작업 보고");
                f.Font = Font; f.AutoScaleMode = AutoScaleMode.Font; f.BackColor = Theme.Bg;
                f.FormBorderStyle = FormBorderStyle.FixedDialog; f.MaximizeBox = false; f.MinimizeBox = false;
                f.StartPosition = FormStartPosition.CenterParent; f.ShowInTaskbar = false;
                int fh = Font.Height;
                var card = new Card { Title = st.Stopped ? "작업을 중지했어요" : "작업이 끝났어요", Note = string.Format("{0:yyyy-MM-dd HH:mm} 시작 · 걸린 시간 {1}", st.StartAt, FmtTime(st.Sw.Elapsed)),
                    Dock = DockStyle.Fill, Font = Font };
                card.Padding = new Padding(18, card.TitleHeight + 6, 18, 10);
                var sb = new StringBuilder();
                int finished = done + skipped;
                int pct = st.Total == 0 ? 100 : (int)(100L * finished / st.Total);
                sb.AppendLine(string.Format("전체 {0:N0}개 중 {1:N0}개 끝 ({2}%)", st.Total, finished, pct));
                if (left > 0) sb.AppendLine(string.Format("남은 파일 {0:N0}개", left));
                sb.AppendLine();
                sb.AppendLine(string.Format("  · 그대로 복사        {0,7:N0}개", copied));
                sb.AppendLine(string.Format("  · 화질만 조정        {0,7:N0}개", qual));
                sb.AppendLine(string.Format("  · 해상도 축소        {0,7:N0}개", down));
                if (skipped > 0) sb.AppendLine(string.Format("  · 이미 변환돼 건너뜀  {0,7:N0}개", skipped));
                if (warn > 0) sb.AppendLine(string.Format("  · 확인 필요(⚠)       {0,7:N0}개", warn));
                if (err > 0) sb.AppendLine(string.Format("  · 오류               {0,7:N0}개", err));
                sb.AppendLine();
                if (st.Stopped && left > 0)
                    sb.AppendLine("이어서 하려면: 같은 파일·폴더가 목록에 있는 그대로 [변환 시작]을 다시 누르세요.\n'이미 변환한 파일은 건너뛰기'가 켜져 있으면 끝난 파일은 건너뛰고 남은 파일만 변환합니다.");
                if (reportPath != null) sb.AppendLine("\n보고서 파일: " + reportPath);
                var txt = new Label { Text = sb.ToString(), AutoSize = false, Dock = DockStyle.Fill, ForeColor = Theme.Text, BackColor = Theme.Card };
                card.Controls.Add(txt);
                var btns = new FlowLayoutPanel { Dock = DockStyle.Bottom, FlowDirection = FlowDirection.RightToLeft, Height = fh * 3, Padding = new Padding(10, 6, 10, 6), BackColor = Theme.Bg };
                var bClose = Btn("닫기", (s, e) => f.Close()).Style(Theme.Pink, Color.White, Theme.PinkHover);
                btns.Controls.Add(bClose);
                if (reportPath != null)
                    btns.Controls.Add(Btn("보고서 열기", (s, e) => { try { Process.Start(reportPath); } catch { } }));
                string folder = st.Custom ?? (st.Jobs.Count > 0 ? st.Jobs[0].Root : null);
                if (folder != null && Directory.Exists(folder))
                    btns.Controls.Add(Btn("결과 폴더 열기", (s, e) => { try { Process.Start("explorer.exe", "\"" + folder + "\""); } catch { } }));
                var pad = new Panel { Dock = DockStyle.Fill, Padding = new Padding(12, 12, 12, 0), BackColor = Theme.Bg };
                pad.Controls.Add(card);
                f.Controls.Add(pad); f.Controls.Add(btns);
                int lines = sb.ToString().Split('\n').Length;
                f.ClientSize = new Size(fh * 36, card.Padding.Top + 10 + (lines + 2) * (fh + 1) + btns.Height + 24);
                f.AcceptButton = bClose;
                f.ShowDialog(this);
            }
        }

        static string WriteRunReport(string root, List<Job> jobs, RunState st)
        {
            try
            {
                Directory.CreateDirectory(root);
                string path = Path.Combine(root, string.Format("_작업보고서_{0:yyyyMMdd_HHmmss}.txt", DateTime.Now));
                var sb = new StringBuilder();
                var done = jobs.Where(j => j.State == JobState.Done && j.Result != null).ToList();
                var skipped = jobs.Where(j => j.State == JobState.Skipped).ToList();
                var left = jobs.Where(j => j.State != JobState.Done && j.State != JobState.Skipped).ToList();
                sb.AppendLine(AppTitle + " " + AppVersion + " — 작업 보고서");
                sb.AppendLine("==================================================");
                sb.AppendLine("결과: " + (st.Stopped ? "중지됨 (사용자가 중지)" : "완료"));
                sb.AppendLine(string.Format("시작: {0:yyyy-MM-dd HH:mm:ss}", st.StartAt));
                sb.AppendLine(string.Format("끝:   {0:yyyy-MM-dd HH:mm:ss}   (걸린 시간 {1})", DateTime.Now, FmtTime(st.Sw.Elapsed)));
                sb.AppendLine("저장 위치: " + root);
                sb.AppendLine(string.Format("설정: 사진 {0}KB 미만 · 화질 하한 {1} · 최소 해상도 {2} · PDF {3} · 같은 폴더 같은 비율 {4} · 위치·촬영정보 지우기 {5}",
                    st.MaxBytes / 1000, st.MinQ, st.MinEdge > 0 ? "긴 변 " + st.MinEdge + "px" : "끔",
                    st.PdfPerPage ? "쪽당 " + (st.PdfMaxBytes / 1000) + "KB 미만" : "파일 전체 " + (st.PdfMaxBytes / 1000000) + "MB 미만",
                    st.UniformOn ? "켬" : "끔", st.Strip ? "켬" : "끔"));
                sb.AppendLine();
                sb.AppendLine("■ 요약");
                sb.AppendLine(string.Format("  전체 파일            {0,8:N0}개", jobs.Count));
                sb.AppendLine(string.Format("  끝난 파일            {0,8:N0}개", done.Count + skipped.Count));
                sb.AppendLine(string.Format("    - 그대로 복사       {0,8:N0}", done.Count(j => j.Result.Status == FitStatus.Copied)));
                sb.AppendLine(string.Format("    - 화질만 조정       {0,8:N0}", done.Count(j => j.Result.Status == FitStatus.QualityOnly)));
                sb.AppendLine(string.Format("    - 해상도 축소       {0,8:N0}", done.Count(j => j.Result.Status == FitStatus.Downscaled)));
                sb.AppendLine(string.Format("    - 이미 변환돼 건너뜀 {0,8:N0}", skipped.Count));
                sb.AppendLine(string.Format("    - 오류              {0,8:N0}", done.Count(j => j.Result.Status == FitStatus.Error)));
                sb.AppendLine(string.Format("  남은 파일            {0,8:N0}개", left.Count));
                sb.AppendLine(string.Format("  결과 용량 합계       {0}", FmtSize(done.Where(j => j.Result.Status != FitStatus.Error).Sum(j => j.Result.OutBytes))));
                sb.AppendLine();
                if (left.Count > 0)
                {
                    sb.AppendLine("■ 이어서 하려면");
                    sb.AppendLine("  같은 폴더를 다시 넣고(또는 목록 그대로) 같은 설정으로 [변환 시작]을 누르세요.");
                    sb.AppendLine("  '이미 변환한 파일은 건너뛰기'가 켜져 있으면 끝난 파일은 건너뛰고 남은 파일만 변환합니다.");
                    sb.AppendLine();
                }
                sb.AppendLine("■ 폴더별");
                foreach (var g in jobs.GroupBy(j => Path.GetDirectoryName(j.Item.Rel) ?? "", StringComparer.OrdinalIgnoreCase).OrderBy(g => g.Key, StringComparer.CurrentCultureIgnoreCase))
                {
                    int t = g.Count(), d = g.Count(j => j.State == JobState.Done || j.State == JobState.Skipped);
                    sb.AppendLine(string.Format("  {0,-40} {1,6:N0} / {2,6:N0}{3}", g.Key.Length == 0 ? "(맨 위)" : g.Key, d, t, d < t ? string.Format("   남음 {0:N0}", t - d) : "   끝"));
                }
                var bad = done.Where(j => j.Result.Status == FitStatus.Error || j.Result.Over || j.Result.PagesOver > 0).ToList();
                if (bad.Count > 0)
                {
                    sb.AppendLine();
                    sb.AppendLine("■ 오류·확인 필요 파일");
                    foreach (var j in bad)
                        sb.AppendLine("  " + j.Item.Rel + "  —  " + (j.Result.Status == FitStatus.Error ? "오류: " + j.Result.Error : "⚠ " + (j.Result.Note ?? "기준 초과")));
                }
                if (left.Count > 0)
                {
                    sb.AppendLine();
                    sb.AppendLine(string.Format("■ 남은 파일 ({0:N0}개)", left.Count));
                    foreach (var j in left) sb.AppendLine("  " + j.Item.Rel);
                }
                File.WriteAllText(path, sb.ToString(), new UTF8Encoding(true));
                return path;
            }
            catch { return null; }
        }

        static string FirstCsvField(string line)
        {
            if (!line.StartsWith("\"")) { int c = line.IndexOf(','); return c < 0 ? line : line.Substring(0, c); }
            var sb = new StringBuilder();
            for (int i = 1; i < line.Length; i++)
            {
                if (line[i] == '"') { if (i + 1 < line.Length && line[i + 1] == '"') { sb.Append('"'); i++; } else break; }
                else sb.Append(line[i]);
            }
            return sb.ToString();
        }

        static void WriteCsv(string root, IEnumerable<Job> jobs, HashSet<string> keepOld)
        {
            try
            {
                var sb = new StringBuilder();
                sb.AppendLine("원본파일,결과파일,원본KB,결과KB,원본해상도(PDF는 쪽수),결과해상도,JPEG화질,처리내용");
                // 이어서 한 경우: 앞서 끝낸 파일의 기록은 예전 CSV에서 그대로 옮겨 옴
                string old = Path.Combine(root, "_처리결과.csv");
                if (keepOld.Count > 0 && File.Exists(old))
                    foreach (var line in File.ReadAllLines(old, Encoding.UTF8).Skip(1))
                        if (line.Length > 0 && keepOld.Contains(FirstCsvField(line))) sb.AppendLine(line);
                foreach (var j in jobs.OrderBy(x => x.Item.Rel, StringComparer.CurrentCultureIgnoreCase))
                {
                    var r = j.Result;
                    bool er = r.Status == FitStatus.Error;
                    string kind = (r.PagesOver > 0 && !er ? string.Format("[{0}개 쪽 기준 초과] ", r.PagesOver) : "")
                        + (r.Note != null && !er ? "[" + r.Note + "] " : "")
                        + (r.IsMultiTiff ? string.Format("[TIF {0}쪽 → JPG {1}장] ", r.Pages, r.Pages) : "")
                        + (r.MetaStripped ? "[위치·촬영정보 지움] " : "")
                        + (j.Uniform && !j.UniformSolo ? "[폴더 같은 비율] " : "")
                        + (r.Status == FitStatus.Copied ? "그대로 복사" : r.Status == FitStatus.QualityOnly ? "화질만 조정" : r.Status == FitStatus.Downscaled ? "해상도 축소" : "오류: " + r.Error);
                    string dstRel = j.Dst.StartsWith(root, StringComparison.OrdinalIgnoreCase) ? j.Dst.Substring(root.Length).TrimStart('\\', '/') : j.Dst;
                    string origRes = r.IsPdf ? (r.Pages > 0 ? r.Pages + "쪽" : "") : (r.OrigW > 0 ? string.Format("{0}x{1}", r.OrigW, r.OrigH) : "");
                    string outRes = r.IsPdf
                        ? (r.ImgChanged > 0 ? string.Format("이미지 {0}/{1}개 재압축", r.ImgChanged, r.ImgTotal) + (r.MinScalePct > 0 && r.MinScalePct < 100 ? string.Format(" (최소 {0}%)", r.MinScalePct) : "") : "")
                          + (r.PerPage ? string.Format(" / 쪽당 최대 {0}KB", Math.Ceiling(r.MaxPageBytes / 1024.0)) : "")
                        : (r.W > 0 ? string.Format("{0}x{1}", r.W, r.H) : "");
                    sb.AppendLine(string.Join(",", new[] {
                        Csv(j.Item.Rel), er ? "" : Csv(dstRel), Math.Ceiling(r.InBytes / 1024.0).ToString(),
                        er ? "" : Math.Ceiling(r.OutBytes / 1024.0).ToString(), Csv(origRes), Csv(outRes),
                        r.Quality > 0 ? r.Quality.ToString() : "", Csv(kind) }));
                }
                Directory.CreateDirectory(root);
                File.WriteAllText(Path.Combine(root, "_처리결과.csv"), sb.ToString(), new UTF8Encoding(true));
            }
            catch { }
        }

        void SetRunning(bool on)
        {
            running = on;
            btnStart.Enabled = !on;
            btnStop.Enabled = on;
            ((RoundButton)btnStop).Style(on ? Theme.Peach : Theme.Gray, on ? Theme.Text : Theme.GrayText, Color.Empty);
            btnStop.Invalidate();
            foreach (Control c in new Control[] { btnAddFolder, btnAddFiles, btnRemove, btnClear, btnOutBrowse, numKb, numQ, numPdf, numPdfPage, numMinEdge,
                chkMinEdge, chkStrip, chkKeep, chkSub, rbPdfFile, rbPdfPage, rbInside, rbCustom, txtOut, chkUniform, chkSkip })
                c.Enabled = !on;
        }

        static string Unique(string path, HashSet<string> taken)
        {
            string dir = Path.GetDirectoryName(path), name = Path.GetFileNameWithoutExtension(path), ext = Path.GetExtension(path);
            string p = path; int i = 1;
            while (!taken.Add(p)) { i++; p = Path.Combine(dir, string.Format("{0}_{1}{2}", name, i, ext)); }
            return p;
        }
        static string Csv(string s)
        {
            if (s == null) return "";
            if (s.IndexOf(',') < 0 && s.IndexOf('"') < 0 && s.IndexOf('\n') < 0) return s;
            return "\"" + s.Replace("\"", "\"\"") + "\"";
        }
        static string FmtSize(long bytes)
        {
            if (bytes >= 104857600) return (bytes / 1024.0 / 1024.0).ToString("N0") + " MB";
            return Math.Ceiling(bytes / 1024.0).ToString("N0") + " KB";
        }
        static string FmtTime(TimeSpan t)
        {
            if (t.TotalHours >= 1) return string.Format("{0}시간 {1}분", (int)t.TotalHours, t.Minutes);
            if (t.TotalMinutes >= 1) return string.Format("{0}분 {1}초", t.Minutes, t.Seconds);
            return string.Format("{0}초", Math.Max(1, t.Seconds));
        }

        // ------------------------------------------------------------------ 설정 기억
        static string SettingsPath { get { return Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "SizeFitResizer", "settings.txt"); } }
        void LoadSettings()
        {
            try
            {
                if (!File.Exists(SettingsPath)) return;
                var d = File.ReadAllLines(SettingsPath, Encoding.UTF8).Select(l => l.Split(new[] { '=' }, 2)).Where(a => a.Length == 2)
                    .GroupBy(a => a[0].Trim()).ToDictionary(g => g.Key, g => g.Last()[1]);
                Action<string, NumericUpDown> num = (key, n) =>
                {
                    decimal v; string s;
                    if (d.TryGetValue(key, out s) && decimal.TryParse(s, out v)) n.Value = Math.Max(n.Minimum, Math.Min(n.Maximum, v));
                };
                Func<string, bool?> flag = key => { string s; return d.TryGetValue(key, out s) ? (bool?)(s == "1") : null; };
                num("kb", numKb); num("pdfpagekb", numPdfPage); num("pdfmb", numPdf); num("q", numQ); num("minedge", numMinEdge);
                if (flag("pdfpage") == true) rbPdfPage.Checked = true; else rbPdfFile.Checked = true;
                if (flag("minedgeon_v191").HasValue) chkMinEdge.Checked = flag("minedgeon_v191").Value;
                // 1.9부터 위치·촬영정보 지우기는 기본 꺼짐 (예전 설정 'strip'은 읽지 않음)
                if (flag("strip2_v191").HasValue) chkStrip.Checked = flag("strip2_v191").Value;
                if (flag("keep_v191").HasValue) chkKeep.Checked = flag("keep_v191").Value;
                if (flag("sub_v191").HasValue) chkSub.Checked = flag("sub_v191").Value;
                if (flag("open_v191").HasValue) chkOpen.Checked = flag("open_v191").Value;
                if (flag("uniform_v191").HasValue) chkUniform.Checked = flag("uniform_v191").Value;
                if (flag("skipdone_v191").HasValue) chkSkip.Checked = flag("skipdone_v191").Value;
                string o; if (d.TryGetValue("out", out o)) txtOut.Text = o;
                if (flag("custom") == true) rbCustom.Checked = true; else rbInside.Checked = true;
            }
            catch { }
        }
        void SaveSettings()
        {
            try
            {
                Directory.CreateDirectory(Path.GetDirectoryName(SettingsPath));
                Func<bool, string> b = x => x ? "1" : "0";
                File.WriteAllLines(SettingsPath, new[] {
                    "kb=" + numKb.Value, "q=" + numQ.Value, "pdfmb=" + numPdf.Value, "minedge=" + numMinEdge.Value,
                    "minedgeon_v191=" + b(chkMinEdge.Checked), "strip2_v191=" + b(chkStrip.Checked), "pdfpagekb=" + numPdfPage.Value,
                    "pdfpage=" + b(rbPdfPage.Checked), "keep_v191=" + b(chkKeep.Checked), "sub_v191=" + b(chkSub.Checked), "open_v191=" + b(chkOpen.Checked),
                    "uniform_v191=" + b(chkUniform.Checked), "skipdone_v191=" + b(chkSkip.Checked),
                    "custom=" + b(rbCustom.Checked), "out=" + txtOut.Text }, Encoding.UTF8);
            }
            catch { }
        }
    }
}

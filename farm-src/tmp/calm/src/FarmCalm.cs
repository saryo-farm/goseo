// 우리들의 동물농장 — 「모양」 (귀여운 / 차분한) 공통 코드
//  · 설정은 다섯 프로그램이 함께 씀: %APPDATA%\우리들의 동물농장\look.txt  (calm / cute)
//  · 차분한 모양: 색 표(Themed.Th 또는 SizeFitResizer.Theme)를 남색·회색으로 바꾸고, 동물 그림을 무늬 없는 아이콘으로
//  · 머리띠 오른쪽에 「모양 [귀여운|차분한]」 단추. 바꾸면 다시 켤 때 적용 (지금 다시 켜기 가능)
//  리플렉션만 쓰므로 어느 프로그램에 붙여도 됨. 프로그램마다 Init("rabbit"|"dog"|"cat"|"sheep"|"foal") 을 맨 먼저 부름.
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.IO;
using System.Reflection;
using System.Text;
using System.Windows.Forms;

namespace FarmCalm
{
    public static class Calm
    {
        public static bool On;           // 이번 실행이 차분한 모양인지
        static string kind = "dog";
        static bool attached;
        static readonly Color Slate = Color.FromArgb(63, 88, 115);

        static string SettingPath
        {
            get
            {
                string d = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "우리들의 동물농장");
                try { Directory.CreateDirectory(d); } catch { }
                return Path.Combine(d, "look.txt");
            }
        }
        static bool ReadSetting()
        {
            try { return File.Exists(SettingPath) && File.ReadAllText(SettingPath).Trim() == "calm"; } catch { return false; }
        }
        static void WriteSetting(bool calm)
        {
            try { File.WriteAllText(SettingPath, calm ? "calm" : "cute", Encoding.UTF8); } catch { }
        }

        // 프로그램 맨 처음(창을 만들기 전)에 불림
        public static void Init(string k)
        {
            kind = k;
            try
            {
                On = ReadSetting();
                if (On) ApplyPalette();
            }
            catch (Exception ex) { Log(ex); }
            try { Application.Idle += OnIdle; } catch { }
        }

        // Th.Init 등 프로그램이 색을 다시 정한 직후 불림
        public static void Reapply()
        {
            if (!On || reapplying) return;
            reapplying = true;
            try { ApplyPalette(); } catch (Exception ex) { Log(ex); }
            finally { reapplying = false; }
        }
        static bool reapplying;

        static void Log(Exception ex)
        {
            try
            {
                string d = Path.GetDirectoryName(SettingPath);
                File.AppendAllText(Path.Combine(d, "look_error.txt"), DateTime.Now + " " + kind + "\r\n" + ex + "\r\n\r\n");
            }
            catch { }
        }

        // ---------------------------------------------------------------- 색 표
        static void Set(Type t, string name, Color c)
        {
            var f = t.GetField(name, BindingFlags.Public | BindingFlags.NonPublic | BindingFlags.Static);
            if (f != null && f.FieldType == typeof(Color)) f.SetValue(null, c);
        }
        static Color H(string hex)
        {
            return Color.FromArgb(Convert.ToInt32(hex.Substring(0, 2), 16), Convert.ToInt32(hex.Substring(2, 2), 16), Convert.ToInt32(hex.Substring(4, 2), 16));
        }
        static void ApplyPalette()
        {
            var asm = Assembly.GetEntryAssembly() ?? Assembly.GetExecutingAssembly();
            var th = asm.GetType("Themed.Th") ?? Assembly.GetExecutingAssembly().GetType("Themed.Th");
            if (th != null)
            {
                System.Runtime.CompilerServices.RuntimeHelpers.RunClassConstructor(th.TypeHandle);
                Set(th, "Bg", H("F3F4F6")); Set(th, "Panel", H("FFFFFF")); Set(th, "Text", H("222831")); Set(th, "Sub", H("6B7280"));
                Set(th, "Line", H("D9DDE3")); Set(th, "Sage", H("6B7A8F"));
                Set(th, "Accent", H("3F5873")); Set(th, "AccentDark", H("2E4258")); Set(th, "AccentLight", H("E6EBF1")); Set(th, "OnAccent", H("FFFFFF"));
                Set(th, "Point", H("5B6B7F")); Set(th, "PointDark", H("3E4C5E")); Set(th, "PointLight", H("ECEEF1"));
            }
            var tm = asm.GetType("SizeFitResizer.Theme") ?? Assembly.GetExecutingAssembly().GetType("SizeFitResizer.Theme");
            if (tm != null)
            {
                System.Runtime.CompilerServices.RuntimeHelpers.RunClassConstructor(tm.TypeHandle);
                Set(tm, "Bg", H("F3F4F6")); Set(tm, "Card", H("FFFFFF")); Set(tm, "CardBorder", H("D9DDE3"));
                Set(tm, "Text", H("222831")); Set(tm, "SubText", H("6B7280"));
                Set(tm, "Pink", H("3F5873")); Set(tm, "PinkHover", H("4E6A88")); Set(tm, "PinkSoft", H("E6EBF1"));
                Set(tm, "Mint", H("E6EBF1")); Set(tm, "MintText", H("2E4258"));
                Set(tm, "Lilac", H("ECEEF1")); Set(tm, "LilacText", H("4B5563"));
                Set(tm, "Peach", H("EEF0F3")); Set(tm, "RowAlt", H("F7F8FA")); Set(tm, "HeadRow", H("EEF0F3"));
            }
        }

        // ---------------------------------------------------------------- 그림
        static Image head, big;
        // Themed.Th.Resource(name) 맨 앞에서 불림. null 이면 원래 그림
        public static Image Res(string name)
        {
            if (!On || name == null || !name.StartsWith("badge.png")) return null;
            return name.EndsWith("|head") ? HeadIcon() : BigIcon();
        }
        public static string Plain(string name)
        {
            return name != null && name.EndsWith("|head") ? name.Substring(0, name.Length - 5) : name;
        }
        // 토끼: Theme.Mascot 맨 앞(큰 그림)과 머리띠
        public static Image RabbitBig() { return On ? BigIcon() : null; }
        public static Image RabbitHead(Image cute) { return On ? HeadIcon() : cute; }

        public static Image HeadIcon()
        {
            if (head != null) return head;
            int s = 128;
            var b = new Bitmap(s, s, System.Drawing.Imaging.PixelFormat.Format32bppArgb);
            using (var g = Graphics.FromImage(b))
            {
                g.SmoothingMode = SmoothingMode.AntiAlias;
                g.Clear(Color.Transparent);
                using (var p = Round(new RectangleF(6, 6, s - 12, s - 12), 26))
                using (var br = new SolidBrush(Slate)) g.FillPath(br, p);
                Glyph(g, s / 2f, s / 2f, s * 0.36f, Color.White, s / 15f);
            }
            return head = b;
        }
        public static Image BigIcon()
        {
            if (big != null) return big;
            int s = 256;
            var b = new Bitmap(s, s, System.Drawing.Imaging.PixelFormat.Format32bppArgb);
            using (var g = Graphics.FromImage(b))
            {
                g.SmoothingMode = SmoothingMode.AntiAlias;
                g.Clear(Color.Transparent);
                using (var br = new SolidBrush(Color.FromArgb(234, 236, 240))) g.FillEllipse(br, 4, 4, s - 8, s - 8);
                Glyph(g, s / 2f, s / 2f, s * 0.36f, Color.FromArgb(107, 122, 143), s / 34f);
            }
            return big = b;
        }

        static GraphicsPath Round(RectangleF r, float rad)
        {
            var p = new GraphicsPath(); float d = rad * 2;
            p.AddArc(r.X, r.Y, d, d, 180, 90); p.AddArc(r.Right - d, r.Y, d, d, 270, 90);
            p.AddArc(r.Right - d, r.Bottom - d, d, d, 0, 90); p.AddArc(r.X, r.Bottom - d, d, d, 90, 90); p.CloseFigure();
            return p;
        }

        static void Glyph(Graphics g, float cx, float cy, float s, Color col, float lw)
        {
            using (var pen = new Pen(col, lw) { StartCap = LineCap.Round, EndCap = LineCap.Round, LineJoin = LineJoin.Round })
            {
                Func<float, float, PointF> P = (x, y) => new PointF(cx + x * s, cy + y * s);
                switch (kind)
                {
                    case "rabbit":   // 용량 줄이기: 네모 안으로 모이는 화살표
                        using (var r = Round(new RectangleF(cx - s * .55f, cy - s * .55f, s * 1.1f, s * 1.1f), s * .12f)) g.DrawPath(pen, r);
                        for (int d = -1; d <= 1; d += 2)
                        {
                            g.DrawLine(pen, P(d * .42f, d * .42f), P(d * .1f, d * .1f));
                            g.DrawLines(pen, new[] { P(d * .1f + d * .2f, d * .1f), P(d * .1f, d * .1f), P(d * .1f, d * .1f + d * .2f) });
                        }
                        break;
                    case "cat":      // 사진
                        using (var r = Round(new RectangleF(cx - s * .6f, cy - s * .45f, s * 1.2f, s * .9f), s * .1f)) g.DrawPath(pen, r);
                        g.DrawLines(pen, new[] { P(-.45f, .3f), P(-.12f, -.05f), P(.1f, .15f), P(.25f, .02f), P(.45f, .3f) });
                        g.DrawEllipse(pen, cx + s * .16f, cy - s * .29f, s * .18f, s * .18f);
                        break;
                    case "sheep":    // PDF 문서
                        g.DrawPolygon(pen, new[] { P(-.42f, -.58f), P(.15f, -.58f), P(.42f, -.3f), P(.42f, .58f), P(-.42f, .58f) });
                        g.DrawLines(pen, new[] { P(.15f, -.58f), P(.15f, -.3f), P(.42f, -.3f) });
                        using (var f = new Font(FontFamily.GenericSansSerif, s * .28f, FontStyle.Bold, GraphicsUnit.Pixel))
                        using (var br = new SolidBrush(col))
                        using (var sf = new StringFormat { Alignment = StringAlignment.Center, LineAlignment = StringAlignment.Center })
                            g.DrawString("PDF", f, br, new RectangleF(cx - s * .42f, cy - s * .05f, s * .84f, s * .4f), sf);
                        break;
                    case "foal":     // 꼬리표(라벨)
                        g.DrawPolygon(pen, new[] { P(-.55f, -.32f), P(.25f, -.32f), P(.6f, 0), P(.25f, .32f), P(-.55f, .32f) });
                        g.DrawEllipse(pen, cx + s * .15f, cy - s * .07f, s * .14f, s * .14f);
                        g.DrawLine(pen, P(-.38f, -.06f), P(-.02f, -.06f));
                        g.DrawLine(pen, P(-.38f, .1f), P(-.12f, .1f));
                        break;
                    default:         // 강아지: 폴더
                        g.DrawPolygon(pen, new[] { P(-.6f, -.35f), P(-.15f, -.35f), P(-.02f, -.2f), P(.6f, -.2f), P(.6f, .45f), P(-.6f, .45f) });
                        g.DrawLine(pen, P(-.6f, -.05f), P(.6f, -.05f));
                        break;
                }
            }
        }

        // ---------------------------------------------------------------- 머리띠의 「모양」 단추
        static void OnIdle(object s, EventArgs e)
        {
            if (attached) return;
            try
            {
                if (Application.OpenForms.Count == 0) return;
                var f = Application.OpenForms[0];
                if (!f.IsHandleCreated) return;
                attached = true;
                Application.Idle -= OnIdle;
                Attach(f);
            }
            catch (Exception ex) { attached = true; Log(ex); }
        }

        static Control FindHeader(Control c)
        {
            foreach (Control x in c.Controls)
            {
                string n = x.GetType().Name;
                if (n == "HeaderPanel" || n == "Header") return x;
                var r = FindHeader(x);
                if (r != null) return r;
            }
            return null;
        }

        // 코드에 직접 적힌 색(연보라 바탕 등)도 차분한 색으로: 채도 있는 바탕색만 남색 계열 회색으로
        static Color CalmOf(Color c)
        {
            if (c.A == 0) return c;
            float h = c.GetHue(), sat = c.GetSaturation(), l = c.GetBrightness();
            int mx = Math.Max(c.R, Math.Max(c.G, c.B)), mn = Math.Min(c.R, Math.Min(c.G, c.B));
            double s2 = mx == 0 ? 0 : (mx - mn) / (double)mx;
            if (s2 < 0.02) return c;
            if (Math.Abs(h - 213) < 12) return c;               // 이미 남색 계열
            if (h < 15 || h > 345) { if (s2 > 0.45) return c; } // 진한 빨강(경고)은 그대로
            double v = mx / 255.0;
            double ns = Math.Min(s2 * 0.45, 0.30), nv = s2 > 0.25 ? v * 0.82 : Math.Min(1.0, v * 1.0);
            // HSV(213°, ns, nv) → RGB
            double hh = 213 / 60.0; int i = (int)hh; double f = hh - i;
            double p = nv * (1 - ns), q = nv * (1 - f * ns), t = nv * (1 - (1 - f) * ns);
            double r, g, b;
            switch (i) { case 3: r = p; g = q; b = nv; break; case 4: r = t; g = p; b = nv; break; default: r = p; g = q; b = nv; break; }
            return Color.FromArgb(c.A, (int)(r * 255), (int)(g * 255), (int)(b * 255));
        }
        static void Recolor(Control c)
        {
            try
            {
                var bc = c.BackColor;
                if (bc != Color.Transparent && !bc.IsSystemColor) { var n = CalmOf(bc); if (n != bc) c.BackColor = n; }
            }
            catch { }
            foreach (Control x in c.Controls) Recolor(x);
        }

        static void Attach(Form f)
        {
            if (On) { try { Recolor(f); f.ControlAdded += (s, e) => Recolor(e.Control); } catch (Exception ex) { Log(ex); } }
            var hdr = FindHeader(f);
            if (hdr == null) return;
            var t = new LookToggle { Font = hdr.Font };
            t.Size = t.GetPreferredSize(Size.Empty);
            hdr.Controls.Add(t);
            t.BringToFront();
            EventHandler place = (s, e) =>
            {
                string ver = "";
                var fv = hdr.GetType().GetField("ver", BindingFlags.Instance | BindingFlags.NonPublic | BindingFlags.Public)
                      ?? hdr.GetType().GetField("Corner", BindingFlags.Instance | BindingFlags.NonPublic | BindingFlags.Public);
                if (fv != null) ver = fv.GetValue(hdr) as string ?? "";
                int vw = ver.Length > 0 ? TextRenderer.MeasureText(ver, hdr.Font).Width : 0;
                // HeaderPanel: 판 표시 알약이 오른쪽 끝에서 (글자폭 + 30) 안쪽에서 시작. 토끼 Header: 글자가 (글자폭 + 18) 안쪽
                int pillLeft = hdr.GetType().Name == "HeaderPanel" ? hdr.Width - vw - 30 : hdr.Width - vw - 18;
                int x = pillLeft - 14 - t.Width;
                int y = Math.Max(2, (hdr.Height - t.Height) / 2 + (hdr.GetType().Name == "HeaderPanel" ? 2 : 0));
                t.Location = new Point(Math.Max(hdr.Width / 2, x), y);
            };
            hdr.Resize += place;
            place(null, null);
        }

        public class LookToggle : Control
        {
            int hot = -1;
            public LookToggle()
            {
                SetStyle(ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.UserPaint | ControlStyles.ResizeRedraw | ControlStyles.SupportsTransparentBackColor, true);
                BackColor = Color.Transparent;
                Cursor = Cursors.Hand;
                var tip = new ToolTip();
                tip.SetToolTip(this, "프로그램 모양을 고릅니다.\n귀여운: 동물 그림과 여러 색 · 차분한: 무늬 없는 아이콘과 남색·회색\n(다섯 프로그램이 함께 바뀌고, 다시 켤 때 적용돼요)");
            }
            int SegW { get { return Math.Max(54, TextRenderer.MeasureText("차분한", BoldFont).Width + 18); } }
            int LabelW { get { return TextRenderer.MeasureText("모양", Font).Width + 6; } }
            Font bold;
            Font BoldFont { get { return bold ?? (bold = new Font(Font, FontStyle.Bold)); } }
            protected override void OnFontChanged(EventArgs e) { bold = null; base.OnFontChanged(e); }
            public override Size GetPreferredSize(Size proposed)
            {
                return new Size(LabelW + SegW * 2 + 2, Math.Max(24, Font.Height + 8));
            }
            Rectangle Seg(int i) { return new Rectangle(LabelW + i * SegW, 0, SegW, Height - 1); }
            protected override void OnPaint(PaintEventArgs e)
            {
                var g = e.Graphics;
                g.SmoothingMode = SmoothingMode.AntiAlias;
                bool calmSel = ReadSetting();
                var fl = TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPrefix | TextFormatFlags.SingleLine;
                TextRenderer.DrawText(g, "모양", Font, new Rectangle(0, 0, LabelW, Height), Color.FromArgb(107, 114, 128), TextFormatFlags.Left | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPrefix);
                var box = new RectangleF(LabelW + .5f, .5f, SegW * 2, Height - 2);
                using (var p = Round(box, box.Height / 2))
                {
                    using (var b = new SolidBrush(Color.FromArgb(238, 240, 243))) g.FillPath(b, p);
                    using (var pen = new Pen(Color.FromArgb(213, 217, 224))) g.DrawPath(pen, p);
                }
                int sel = calmSel ? 1 : 0;
                var sr = Seg(sel); var srf = new RectangleF(sr.X + 2.5f, 2.5f, sr.Width - 4, Height - 6);
                Color acc = calmSel ? Slate : (On ? Slate : AccentOf());
                using (var p = Round(srf, srf.Height / 2)) using (var b = new SolidBrush(acc)) g.FillPath(b, p);
                for (int i = 0; i < 2; i++)
                {
                    var r = Seg(i);
                    Color tc = i == sel ? Color.White : (hot == i ? Color.FromArgb(55, 65, 81) : Color.FromArgb(107, 114, 128));
                    TextRenderer.DrawText(g, i == 0 ? "귀여운" : "차분한", BoldFont, new Rectangle(r.X, 0, r.Width, Height - 1), tc, fl);
                }
            }
            static Color AccentOf()
            {
                try
                {
                    var asm = Assembly.GetEntryAssembly();
                    var th = asm.GetType("Themed.Th");
                    if (th != null) { var f = th.GetField("Accent"); if (f != null) return (Color)f.GetValue(null); }
                    var tm = asm.GetType("SizeFitResizer.Theme");
                    if (tm != null) { var f = tm.GetField("Pink"); if (f != null) return (Color)f.GetValue(null); }
                }
                catch { }
                return Color.FromArgb(150, 150, 160);
            }
            protected override void OnMouseMove(MouseEventArgs e)
            {
                int h = Seg(0).Contains(e.Location) ? 0 : Seg(1).Contains(e.Location) ? 1 : -1;
                if (h != hot) { hot = h; Invalidate(); }
            }
            protected override void OnMouseLeave(EventArgs e) { hot = -1; Invalidate(); }
            protected override void OnMouseClick(MouseEventArgs e)
            {
                if (e.Button != MouseButtons.Left) return;
                int i = Seg(0).Contains(e.Location) ? 0 : Seg(1).Contains(e.Location) ? 1 : -1;
                if (i < 0) return;
                bool wantCalm = i == 1;
                if (wantCalm == ReadSetting()) return;
                WriteSetting(wantCalm);
                Invalidate();
                var form = FindForm();
                string what = wantCalm ? "차분한 모양" : "귀여운 모양";
                if (wantCalm == On)
                {
                    MessageBox.Show(form, what + "으로 되돌렸습니다.", form != null ? form.Text : "모양", MessageBoxButtons.OK, MessageBoxIcon.Information);
                    return;
                }
                var r = MessageBox.Show(form,
                    what + "은 프로그램을 다시 켜면 적용됩니다. (다섯 프로그램이 모두 같이 바뀌어요)\n\n지금 다시 켤까요?\n· 예: 지금 다시 켭니다. 열어 둔 목록이나 하던 작업은 다시 넣어야 해요.\n· 아니요: 다음에 켤 때 바뀝니다.",
                    form != null ? form.Text : "모양", MessageBoxButtons.YesNo, MessageBoxIcon.Question);
                if (r == DialogResult.Yes)
                {
                    try { Application.Restart(); } catch (Exception ex) { Log(ex); }
                }
            }
        }
    }
}

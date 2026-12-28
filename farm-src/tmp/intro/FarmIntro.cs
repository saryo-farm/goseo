// 우리들의 동물농장 — 설치 첫 화면 (헛간 문이 열리고 동물 친구들이 퐁! 튀어나옴)
// 종료 코드: 0 = 풀어 주기(설치 계속), 2 = 다음에 할게요(설치 그만), 1 = 오류
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
using System.IO;
using System.Media;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Windows.Forms;

[assembly: AssemblyTitle("우리들의 동물농장 — 헛간 문 열기")]
[assembly: AssemblyProduct("우리들의 동물농장")]
[assembly: AssemblyCompany("BYC")]
[assembly: AssemblyCopyright("만든이 BYC")]
[assembly: AssemblyVersion("1.0.0.0")]
[assembly: AssemblyFileVersion("1.0.0.0")]

namespace FarmIntro
{
    static class Program
    {
        [DllImport("user32.dll")] static extern bool SetProcessDPIAware();

        [STAThread]
        static int Main(string[] args)
        {
            try
            {
                if (args.Length >= 3 && args[0] == "--frames")
                    return Frames.Render(args[1], int.Parse(args[2]), args.Length > 3 ? double.Parse(args[3], System.Globalization.CultureInfo.InvariantCulture) : 9.0);
                try { if (Environment.OSVersion.Platform == PlatformID.Win32NT) SetProcessDPIAware(); } catch { }
                Application.EnableVisualStyles();
                Application.SetCompatibleTextRenderingDefault(false);
                var f = new IntroForm();
                Application.Run(f);
                return f.Result;
            }
            catch (Exception ex)
            {
                try { File.WriteAllText(Path.Combine(Path.GetTempPath(), "동물농장_헛간문_오류.txt"), ex.ToString()); } catch { }
                return 1;
            }
        }
    }

    // ---------------------------------------------------------------- scene
    class Scene
    {
        public const float W = 760, H = 540;
        public const float DoorsStart = 1.05f, DoorsDur = 0.85f;
        public const float FirstPop = 2.0f, PopGap = 0.42f, Flight = 0.58f;
        public const float RibbonAt = 4.55f, ButtonsAt = 5.05f, End = 5.5f;

        static readonly string[] Keys = { "rabbit", "dog", "cat", "sheep", "foal" };
        static readonly float[] SlotX = { 92, 668, 228, 532, 380 };
        static readonly bool[] Mirror = { false, true, false, true, false };
        const float FeetY = 424;
        const float BarnCX = 380, BarnBottom = 322;

        readonly float k;                     // logical → device pixels
        readonly Dictionary<string, Bitmap> img = new Dictionary<string, Bitmap>();
        Bitmap bgScaled;
        public RectangleF GoRect, NoRect, CloseRect;
        public bool HoverGo, HoverNo, HoverClose;

        public Scene(float scale)
        {
            k = scale;
            foreach (var n in new[] { "bg", "cloud", "barn", "door", "light", "pong", "creak", "creak2", "ribbon",
                                      "btn_go", "btn_go_h", "btn_no", "btn_no_h", "note", "note2", "hint",
                                      "a_rabbit", "a_dog", "a_cat", "a_sheep", "a_foal",
                                      "chip_rabbit", "chip_dog", "chip_cat", "chip_sheep", "chip_foal" })
                img[n] = Load(n);
            // assets are drawn at 2x; pre-scale to device size once
            foreach (var key in new List<string>(img.Keys))
            {
                var b = img[key];
                int w = Math.Max(1, (int)Math.Round(b.Width / 2f * k)), h = Math.Max(1, (int)Math.Round(b.Height / 2f * k));
                var nb = new Bitmap(w, h, PixelFormat.Format32bppPArgb);
                using (var g = Graphics.FromImage(nb))
                {
                    g.InterpolationMode = InterpolationMode.HighQualityBicubic;
                    g.PixelOffsetMode = PixelOffsetMode.HighQuality;
                    g.CompositingMode = CompositingMode.SourceCopy;
                    using (var ia = new ImageAttributes())
                    {
                        ia.SetWrapMode(WrapMode.TileFlipXY);
                        g.DrawImage(b, new Rectangle(0, 0, w, h), 0, 0, b.Width, b.Height, GraphicsUnit.Pixel, ia);
                    }
                }
                b.Dispose();
                img[key] = nb;
            }
            bgScaled = img["bg"];
            var go = img["btn_go"]; var no = img["btn_no"];
            float gw = go.Width / k, gh = go.Height / k, nw = no.Width / k;
            GoRect = new RectangleF(W - 22 - gw, H - 14 - gh, gw, gh);
            NoRect = new RectangleF(GoRect.X - 10 - nw, GoRect.Y, nw, gh);
            CloseRect = new RectangleF(W - 40, 10, 30, 30);
        }

        static Bitmap Load(string n)
        {
            using (var s = Assembly.GetExecutingAssembly().GetManifestResourceStream(n + ".png"))
            using (var b = new Bitmap(s))
                return new Bitmap(b);
        }

        // ------------------------------------------------ easing
        static float Clamp01(float x) { return x < 0 ? 0 : x > 1 ? 1 : x; }
        static float OutBack(float t, float s = 1.9f) { t = Clamp01(t) - 1; return t * t * ((s + 1) * t + s) + 1; }
        static float OutCubic(float t) { t = 1 - Clamp01(t); return 1 - t * t * t; }
        static float InOutSine(float t) { return (float)(0.5 - 0.5 * Math.Cos(Math.PI * Clamp01(t))); }
        static float OutBounce(float t)
        {
            t = Clamp01(t);
            if (t < 1 / 2.75f) return 7.5625f * t * t;
            if (t < 2 / 2.75f) { t -= 1.5f / 2.75f; return 7.5625f * t * t + .75f; }
            if (t < 2.5 / 2.75f) { t -= 2.25f / 2.75f; return 7.5625f * t * t + .9375f; }
            t -= 2.625f / 2.75f; return 7.5625f * t * t + .984375f;
        }

        // ------------------------------------------------ drawing helpers (logical coords)
        void Img(Graphics g, string n, float x, float y, float sx = 1, float sy = 1, float alpha = 1, float rotDeg = 0, bool flip = false)
        {
            var b = img[n];
            float w = b.Width / k * sx, h = b.Height / k * sy;
            if (alpha <= 0.01f || Math.Abs(w) < 0.2f || h < 0.2f) return;
            var st = g.Save();
            g.TranslateTransform(x * k, y * k);
            if (rotDeg != 0) g.RotateTransform(rotDeg);
            if (flip) g.ScaleTransform(-1, 1);
            var dst = new RectangleF(-w / 2 * k, -h * k, w * k, h * k);   // anchor: bottom-center
            if (alpha >= 0.995f && rotDeg == 0 && Math.Abs(sx - 1) < 0.001f && Math.Abs(sy - 1) < 0.001f && !flip)
                g.DrawImageUnscaled(b, (int)Math.Round(dst.X), (int)Math.Round(dst.Y));
            else if (alpha >= 0.995f)
                g.DrawImage(b, dst);
            else
                using (var ia = Fade(alpha))
                    g.DrawImage(b, Rectangle.Round(dst), 0f, 0f, (float)b.Width, (float)b.Height, GraphicsUnit.Pixel, ia);
            g.Restore(st);
        }
        static ImageAttributes Fade(float a)
        {
            var cm = new ColorMatrix { Matrix33 = a };
            var ia = new ImageAttributes(); ia.SetColorMatrix(cm); return ia;
        }
        void ImgTL(Graphics g, string n, float x, float y, float alpha = 1)
        {
            var b = img[n];
            Img(g, n, x + b.Width / k / 2, y + b.Height / k, 1, 1, alpha);
        }

        // ------------------------------------------------ the frame
        public void Draw(Graphics g, float t, bool showButtons)
        {
            g.SmoothingMode = SmoothingMode.AntiAlias;
            g.InterpolationMode = InterpolationMode.HighQualityBilinear;
            g.PixelOffsetMode = PixelOffsetMode.Half;
            g.CompositingQuality = CompositingQuality.HighSpeed;

            g.DrawImageUnscaled(bgScaled, 0, 0);

            // drifting clouds
            float cw = img["cloud"].Width / k;
            for (int i = 0; i < 2; i++)
            {
                float span = W + cw * 2;
                float cx = ((i == 0 ? 120 : 520) + t * (i == 0 ? 7 : 4.5f)) % span;
                Img(g, "cloud", cx - cw / 2, i == 0 ? 96 : 66, i == 0 ? 1f : 0.8f, i == 0 ? 1f : 0.8f, 0.95f);
            }

            // ---- barn pops up
            float bp = Clamp01(t / 0.55f);
            float bsy = OutBack(bp, 2.2f), bsx = 0.6f + 0.4f * OutBack(bp, 1.4f);
            // door rattle
            float rattle = 0;
            if (t > 0.6f && t < DoorsStart) rattle = (float)Math.Sin((t - 0.6f) * 70) * 1.6f * (1 - (t - 0.6f) / (DoorsStart - 0.6f));
            // shadow
            using (var br = new SolidBrush(Color.FromArgb((int)(60 * Clamp01(bp * 2)), 60, 90, 40)))
                g.FillEllipse(br, (BarnCX - 135 * bsx) * k, (BarnBottom - 9) * k, 270 * bsx * k, 20 * k);

            float doorsOpen = InOutSine((t - DoorsStart) / DoorsDur);   // 0 closed → 1 flat against wall
            if (bp > 0)
            {
                var st = g.Save();
                g.TranslateTransform(BarnCX * k, BarnBottom * k);
                g.ScaleTransform(bsx, bsy);
                g.TranslateTransform(-BarnCX * k, -BarnBottom * k);
                Img(g, "barn", BarnCX, BarnBottom);
                // light spill on the ground (only when open)
                if (doorsOpen > 0.05f)
                {
                    float la = Clamp01(doorsOpen * 1.2f) * (0.85f + 0.15f * (float)Math.Sin(t * 3));
                    Img(g, "light", BarnCX, BarnBottom + img["light"].Height / k - 2, 1, 1, la);
                }
                DrawDoors(g, doorsOpen, rattle);
                g.Restore(st);
            }

            // dust puffs when the barn lands
            if (t > 0.3f && t < 1.0f)
            {
                float u = (t - 0.3f) / 0.7f;
                using (var br = new SolidBrush(Color.FromArgb((int)(150 * (1 - u)), 255, 250, 240)))
                    for (int i = 0; i < 6; i++)
                    {
                        float side = i < 3 ? -1 : 1; int j = i % 3;
                        float x = BarnCX + side * (120 + u * (30 + j * 18)), y = BarnBottom - 4 - u * (8 + j * 5);
                        float r = 6 + j * 3 + u * 6;
                        g.FillEllipse(br, (x - r) * k, (y - r) * k, 2 * r * k, 2 * r * k);
                    }
            }

            // ---- creak bubble
            if (t > 0.62f && t < DoorsStart + DoorsDur + 0.25f)
            {
                float a = Clamp01((t - 0.62f) / 0.12f) * Clamp01((DoorsStart + DoorsDur + 0.25f - t) / 0.25f);
                float s = OutBack(Clamp01((t - 0.62f) / 0.25f));
                bool second = t > DoorsStart + 0.05f;
                Img(g, second ? "creak" : "creak2", BarnCX + 112, BarnBottom - 104, s, s, a);
            }

            // ---- animals (sort: those still in the doorway first)
            for (int i = 0; i < 5; i++) DrawAnimal(g, i, t);

            // ---- "퐁!" bursts + sparkles
            for (int i = 0; i < 5; i++)
            {
                float t0 = FirstPop + i * PopGap;
                float u = t - t0;
                if (u < 0 || u > 0.6f) continue;
                float s = u < 0.12f ? OutBack(u / 0.12f, 2.5f) : 1 + 0.03f * (float)Math.Sin(u * 30);
                float a = u < 0.38f ? 1 : Clamp01(1 - (u - 0.38f) / 0.22f);
                float side = (SlotX[i] < BarnCX) ? -1 : (SlotX[i] > BarnCX ? 1 : 0);
                float px = BarnCX + side * 60 + (side == 0 ? 0 : 0), py = BarnBottom - 92 - (side == 0 ? 18 : 0);
                Img(g, "pong", px, py, s, s, a, side * -8);
                Sparkles(g, BarnCX, BarnBottom - 40, u, i);
            }

            // ---- floating hearts after everyone landed
            float allIn = FirstPop + 4 * PopGap + Flight;
            if (t > allIn + 0.2f)
                for (int h = 0; h < 5; h++)
                {
                    float period = 2.6f, off = h * 0.53f + 0.2f;
                    float u = ((t - allIn + off) % period) / 1.3f;
                    if (u > 1) continue;
                    int ai = (h * 3) % 5;
                    float hx = SlotX[ai] + 18 * (Mirror[ai] ? -1 : 1) + (float)Math.Sin(u * 6 + h) * 5;
                    float hy = FeetY - 92 - u * 46;
                    Heart(g, hx, hy, 6.5f * (0.6f + 0.4f * OutBack(u * 3)), (1 - u) * 0.9f);
                }

            // ---- ribbon drops in
            if (t > RibbonAt)
            {
                float u = (t - RibbonAt) / 0.7f;
                float y = -70 + (82 + 70) * OutBounce(u);
                Img(g, "ribbon", W / 2, y, 1, 1, Clamp01(u * 4));
            }

            // ---- bottom row
            if (showButtons && t > ButtonsAt)
            {
                float a = Clamp01((t - ButtonsAt) / 0.35f);
                float lift = (1 - OutCubic((t - ButtonsAt) / 0.4f)) * 14;
                ImgTL(g, "note", 16, H - 12 - img["note"].Height / k + lift, a);
                ImgTL(g, HoverNo ? "btn_no_h" : "btn_no", NoRect.X, NoRect.Y + lift, a);
                float pulse = (t > ButtonsAt + 0.6f) ? 1 + 0.035f * (float)Math.Sin((t - ButtonsAt) * 5) : 1;
                var gb = img["btn_go"];
                Img(g, HoverGo ? "btn_go_h" : "btn_go", GoRect.X + GoRect.Width / 2, GoRect.Bottom + lift - (pulse - 1) * GoRect.Height / 2, pulse, pulse, a);
            }
            else if (showButtons && t > 0.7f)
            {
                float a = Clamp01((t - 0.7f) / 0.4f) * 0.85f;
                var hb = img["hint"];
                ImgTL(g, "hint", W - 16 - hb.Width / k, H - 12 - hb.Height / k, a);
            }

            // ---- close button & frame
            if (showButtons)
            {
                var c = CloseRect;
                using (var br = new SolidBrush(HoverClose ? Color.FromArgb(220, 255, 255, 255) : Color.FromArgb(120, 255, 255, 255)))
                    g.FillEllipse(br, c.X * k, c.Y * k, c.Width * k, c.Height * k);
                using (var pen = new Pen(Color.FromArgb(HoverClose ? 230 : 160, 130, 90, 70), 2.2f * k))
                {
                    pen.StartCap = pen.EndCap = LineCap.Round;
                    float m = 10;
                    g.DrawLine(pen, (c.X + m) * k, (c.Y + m) * k, (c.Right - m) * k, (c.Bottom - m) * k);
                    g.DrawLine(pen, (c.Right - m) * k, (c.Y + m) * k, (c.X + m) * k, (c.Bottom - m) * k);
                }
            }
        }

        void DrawDoors(Graphics g, float open, float rattle)
        {
            // door is 55 x 94, hinges at x=325 (left) and x=435 (right); swings 180° to lie flat on the wall
            var d = img["door"];
            float dw = d.Width / k, dh = d.Height / k;
            float ang = (float)(Math.PI * open);
            float f = (float)Math.Cos(ang);                  // 1 → -1
            float lift = 1 + 0.07f * (float)Math.Sin(ang);   // comes towards us a bit
            float shade = 0.28f * (float)Math.Sin(ang) + (open > 0.5f ? 0.10f : 0);
            for (int side = 0; side < 2; side++)
            {
                float hinge = side == 0 ? BarnCX - 55 : BarnCX + 55;
                float dir = side == 0 ? 1 : -1;               // towards the doorway centre when closed
                float w = dw * f * dir;                       // signed width
                float x0 = hinge, x1 = hinge + w;
                float left = Math.Min(x0, x1), width = Math.Abs(w);
                if (width < 0.6f) continue;
                float top = BarnBottom - dh * lift, h = dh * lift;
                bool mirrored = (w < 0);
                var st = g.Save();
                g.TranslateTransform(rattle * (side == 0 ? 1 : -1) * k * (open > 0 ? 0 : 1), 0);
                var dst = new RectangleF(left * k, top * k, width * k, h * k);
                // left door image hinge on its left side; right door is a mirror
                bool flipX = mirrored;
                var pts = flipX
                    ? new[] { new PointF(dst.Right, dst.Top), new PointF(dst.Left, dst.Top), new PointF(dst.Right, dst.Bottom) }
                    : new[] { new PointF(dst.Left, dst.Top), new PointF(dst.Right, dst.Top), new PointF(dst.Left, dst.Bottom) };
                g.DrawImage(d, pts, new RectangleF(0, 0, d.Width, d.Height), GraphicsUnit.Pixel);
                if (shade > 0.01f)
                    using (var br = new SolidBrush(Color.FromArgb((int)(255 * shade), 70, 25, 15)))
                        g.FillRectangle(br, dst);
                g.Restore(st);
            }
        }

        void DrawAnimal(Graphics g, int i, float t)
        {
            float t0 = FirstPop + i * PopGap;
            if (t < t0) return;
            string n = "a_" + Keys[i];
            float u = (t - t0) / Flight;
            float sx0 = BarnCX, sy0 = BarnBottom - 4;
            float tx = SlotX[i], ty = FeetY;
            float x, y, s, rot = 0, sqx = 1, sqy = 1;
            if (u < 1)
            {
                float e = u;   // linear in x for a nice parabola
                x = sx0 + (tx - sx0) * e;
                float arcH = (i == 4) ? 120 : 165;
                y = sy0 + (ty - sy0) * e - arcH * 4 * u * (1 - u);
                s = 0.38f + 0.62f * OutCubic(u);
                rot = (tx < BarnCX ? -1 : tx > BarnCX ? 1 : 0) * 14 * (float)Math.Sin(Math.PI * u);
                // stretch on take-off
                sqy = 1 + 0.18f * (float)Math.Sin(Math.PI * Math.Min(1, u * 2)); sqx = 1 / sqy;
            }
            else
            {
                x = tx; y = ty; s = 1;
                float tau = t - t0 - Flight;
                float sq = 0.24f * (float)Math.Exp(-tau * 8) * (float)Math.Cos(tau * 24);
                sqy = 1 - sq; sqx = 1 + sq * 0.8f;
                // idle hop
                float allIn = FirstPop + 4 * PopGap + Flight;
                if (t > allIn + 0.3f)
                {
                    float period = 1.9f, ph = ((t - allIn) + i * 0.37f) % period;
                    if (ph < 0.34f) { float v = ph / 0.34f; y -= 9 * 4 * v * (1 - v); }
                }
                // name chip
                float ca = Clamp01(tau / 0.25f);
                float cs = OutBack(Clamp01(tau / 0.3f));
                Img(g, "chip_" + Keys[i], tx, FeetY + 6 + img["chip_" + Keys[i]].Height / k * cs, cs, cs, ca);
                // ground shadow
                using (var br = new SolidBrush(Color.FromArgb(55, 40, 80, 30)))
                    g.FillEllipse(br, (tx - 30) * k, (ty - 5) * k, 60 * k, 10 * k);
            }
            Img(g, n, x, y, s * sqx, s * sqy, 1, rot, Mirror[i]);
        }

        void Sparkles(Graphics g, float cx, float cy, float u, int seed)
        {
            if (u > 0.55f) return;
            var rnd = new Random(seed * 31 + 7);
            float a = 1 - u / 0.55f;
            using (var br = new SolidBrush(Color.FromArgb((int)(255 * a), 255, 214, 92)))
            using (var br2 = new SolidBrush(Color.FromArgb((int)(220 * a), 255, 255, 255)))
                for (int j = 0; j < 8; j++)
                {
                    double ang = j * Math.PI * 2 / 8 + rnd.NextDouble() * 0.5;
                    float dist = 18 + OutCubic(u / 0.55f) * (60 + (float)rnd.NextDouble() * 40);
                    float x = cx + (float)Math.Cos(ang) * dist, y = cy + (float)Math.Sin(ang) * dist * 0.8f - u * 20;
                    Star(g, j % 3 == 0 ? br2 : br, x, y, 5.5f * (1 - u * 0.6f));
                }
        }
        void Star(Graphics g, Brush b, float x, float y, float r)
        {
            var p = new PointF[10];
            for (int i = 0; i < 10; i++)
            {
                double a = -Math.PI / 2 + i * Math.PI / 5; float rr = i % 2 == 0 ? r : r * 0.45f;
                p[i] = new PointF((x + (float)Math.Cos(a) * rr) * k, (y + (float)Math.Sin(a) * rr) * k);
            }
            g.FillPolygon(b, p);
        }
        void Heart(Graphics g, float x, float y, float r, float a)
        {
            if (a <= 0.02f) return;
            using (var path = new GraphicsPath())
            {
                path.AddBezier((x) * k, (y + r * .9f) * k, (x - r * 1.4f) * k, (y - r * .1f) * k, (x - r * .6f) * k, (y - r * 1.2f) * k, x * k, (y - r * .35f) * k);
                path.AddBezier(x * k, (y - r * .35f) * k, (x + r * .6f) * k, (y - r * 1.2f) * k, (x + r * 1.4f) * k, (y - r * .1f) * k, x * k, (y + r * .9f) * k);
                using (var br = new SolidBrush(Color.FromArgb((int)(255 * a), 240, 107, 120)))
                    g.FillPath(br, path);
            }
        }
    }

    // ---------------------------------------------------------------- sounds
    class Sounds
    {
        readonly Dictionary<string, SoundPlayer> p = new Dictionary<string, SoundPlayer>();
        public Sounds()
        {
            foreach (var n in new[] { "pop0", "pop1", "pop2", "pop3", "pop4", "chime", "creak" })
            {
                try
                {
                    var s = Assembly.GetExecutingAssembly().GetManifestResourceStream(n + ".wav");
                    var ms = new MemoryStream(); s.CopyTo(ms); ms.Position = 0;
                    var sp = new SoundPlayer(ms); sp.Load(); p[n] = sp;
                }
                catch { }
            }
        }
        public void Play(string n) { try { SoundPlayer s; if (p.TryGetValue(n, out s)) s.Play(); } catch { } }
    }

    // ---------------------------------------------------------------- window
    class IntroForm : Form
    {
        [DllImport("dwmapi.dll")] static extern int DwmSetWindowAttribute(IntPtr h, int attr, ref int v, int size);

        public int Result = 2;
        readonly Scene scene;
        readonly Sounds snd;
        readonly Stopwatch sw = new Stopwatch();
        readonly Timer timer = new Timer { Interval = 15 };
        readonly float k;
        float skip;          // time added by "click to skip"
        int nextCue;
        readonly float[] cueT;
        readonly string[] cueS;

        public IntroForm()
        {
            using (var g = Graphics.FromHwnd(IntPtr.Zero)) k = Math.Max(1f, g.DpiX / 96f);
            Text = "우리들의 동물농장";
            FormBorderStyle = FormBorderStyle.None;
            StartPosition = FormStartPosition.CenterScreen;
            ClientSize = new Size((int)(Scene.W * k), (int)(Scene.H * k));
            ShowInTaskbar = true; TopMost = true; KeyPreview = true;
            BackColor = Color.FromArgb(253, 240, 226);
            SetStyle(ControlStyles.AllPaintingInWmPaint | ControlStyles.UserPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.ResizeRedraw, true);
            try { Icon = Icon.ExtractAssociatedIcon(Application.ExecutablePath); } catch { }
            scene = new Scene(k);
            snd = new Sounds();
            cueT = new[] { 0.62f, Scene.DoorsStart, Scene.FirstPop, Scene.FirstPop + Scene.PopGap, Scene.FirstPop + 2 * Scene.PopGap, Scene.FirstPop + 3 * Scene.PopGap, Scene.FirstPop + 4 * Scene.PopGap, Scene.RibbonAt + 0.05f };
            cueS = new[] { "", "creak", "pop0", "pop1", "pop2", "pop3", "pop4", "chime" };
            timer.Tick += (s, e) => { Cues(); Invalidate(); };
            Shown += (s, e) => { sw.Start(); timer.Start(); Activate(); };
            MouseMove += (s, e) => Hover(e.Location);
            MouseLeave += (s, e) => { scene.HoverGo = scene.HoverNo = scene.HoverClose = false; Cursor = Cursors.Default; };
            MouseDown += (s, e) => Click_(e.Location);
            KeyDown += (s, e) =>
            {
                if (e.KeyCode == Keys.Escape) { Result = 2; Close(); }
                else if (e.KeyCode == Keys.Enter || e.KeyCode == Keys.Space)
                {
                    if (T < Scene.End) SkipToEnd(); else { Result = 0; Close(); }
                }
            };
        }

        protected override CreateParams CreateParams
        {
            get { var cp = base.CreateParams; cp.ClassStyle |= 0x20000; /* CS_DROPSHADOW */ return cp; }
        }

        protected override void OnHandleCreated(EventArgs e)
        {
            base.OnHandleCreated(e);
            bool rounded = false;
            try { int pref = 2; rounded = DwmSetWindowAttribute(Handle, 33, ref pref, 4) == 0 && Environment.OSVersion.Version.Build >= 22000; } catch { }
            if (!rounded)
            {
                int r = (int)(18 * k);
                var p = new GraphicsPath();
                var rc = new Rectangle(0, 0, ClientSize.Width, ClientSize.Height);
                p.AddArc(rc.X, rc.Y, r, r, 180, 90); p.AddArc(rc.Right - r, rc.Y, r, r, 270, 90);
                p.AddArc(rc.Right - r, rc.Bottom - r, r, r, 0, 90); p.AddArc(rc.X, rc.Bottom - r, r, r, 90, 90); p.CloseFigure();
                Region = new Region(p);
            }
        }

        float T { get { return (float)sw.Elapsed.TotalSeconds + skip; } }

        void Cues()
        {
            float t = T;
            while (nextCue < cueT.Length && t >= cueT[nextCue])
            {
                // when skipping, don't machine-gun all the sounds
                if (t - cueT[nextCue] < 0.25f && cueS[nextCue] != "") snd.Play(cueS[nextCue]);
                nextCue++;
            }
        }

        void SkipToEnd()
        {
            float t = T;
            if (t < Scene.End) skip += Scene.End - t;
            nextCue = cueT.Length;
        }

        void Hover(Point p)
        {
            float x = p.X / k, y = p.Y / k;
            bool btn = T > Scene.ButtonsAt;
            scene.HoverGo = btn && scene.GoRect.Contains(x, y);
            scene.HoverNo = btn && scene.NoRect.Contains(x, y);
            scene.HoverClose = scene.CloseRect.Contains(x, y);
            Cursor = (scene.HoverGo || scene.HoverNo || scene.HoverClose) ? Cursors.Hand : Cursors.Default;
        }

        void Click_(Point p)
        {
            float x = p.X / k, y = p.Y / k;
            if (scene.CloseRect.Contains(x, y)) { Result = 2; Close(); return; }
            if (T < Scene.ButtonsAt) { SkipToEnd(); return; }
            if (scene.GoRect.Contains(x, y)) { Result = 0; Close(); }
            else if (scene.NoRect.Contains(x, y)) { Result = 2; Close(); }
        }

        protected override void OnPaint(PaintEventArgs e)
        {
            scene.Draw(e.Graphics, T, true);
            using (var pen = new Pen(Color.FromArgb(90, 150, 110, 90), 1))
                e.Graphics.DrawRectangle(pen, 0, 0, ClientSize.Width - 1, ClientSize.Height - 1);
        }

        protected override void OnPaintBackground(PaintEventArgs e) { }
    }

    // ---------------------------------------------------------------- preview frames (for checking)
    static class Frames
    {
        public static int Render(string dir, int fps, double seconds)
        {
            Directory.CreateDirectory(dir);
            var sc = new Scene(1f);
            int n = (int)(seconds * fps);
            using (var bmp = new Bitmap((int)Scene.W, (int)Scene.H, PixelFormat.Format32bppPArgb))
            using (var g = Graphics.FromImage(bmp))
                for (int i = 0; i < n; i++)
                {
                    g.Clear(Color.White);
                    sc.Draw(g, (float)i / fps, true);
                    bmp.Save(Path.Combine(dir, string.Format("f{0:0000}.png", i)), ImageFormat.Png);
                }
            return 0;
        }
    }
}

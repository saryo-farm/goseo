using System;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
using System.Drawing.Text;
using System.Runtime.InteropServices;

namespace LabelTool
{
    // 칸 한가운데에 '실제로 찍히는 글자 모양'이 오도록 맞추기.
    // 글꼴마다 위아래 여백(줄 높이)이 달라서, 줄 높이로 가운데를 맞추면 글자가 조금 위나 아래로 치우칩니다.
    // 같은 글자를 보이지 않는 그림에 먼저 그려 실제 잉크가 묻는 범위를 재고, 그 범위의 가운데를 칸 가운데로 옮겨 찍습니다.
    public static class InkCenter
    {
        public static void DrawLabel(Graphics g, float k, Template t, RectangleF cell, string[] v)
        {
            bool vc = t != null && !t.IsFree && t.VCenter;
            bool hc = vc && t.Lines != null && t.Lines.Count > 0 && t.Lines.TrueForAll(l => l.Align == 1);
            if (!vc || cell.Width < 4 || cell.Height < 4) { Render.DrawLabel(g, k, t, cell, v); return; }
            RectangleF ink;
            if (!Measure(g, k, t, cell, v, out ink)) { Render.DrawLabel(g, k, t, cell, v); return; }
            float dx = hc ? (cell.Width / 2f) - (ink.X + ink.Width / 2f) : 0f;
            float dy = (cell.Height / 2f) - (ink.Y + ink.Height / 2f);
            // 글자가 칸 밖으로 나가지 않을 만큼만
            if (Math.Abs(dx) > cell.Width * 0.25f || Math.Abs(dy) > cell.Height * 0.25f) { Render.DrawLabel(g, k, t, cell, v); return; }
            Render.DrawLabel(g, k, t, new RectangleF(cell.X + dx, cell.Y + dy, cell.Width, cell.Height), v);
        }

        // ink: 칸 왼쪽 위를 (0,0)으로 한 잉크 범위 (픽셀)
        static bool Measure(Graphics g, float k, Template t, RectangleF cell, string[] v, out RectangleF ink)
        {
            ink = RectangleF.Empty;
            // 너무 큰 그림은 피함: 재는 해상도를 최대 1mm당 24픽셀로
            float scale = Math.Min(1f, 24f / Math.Max(0.01f, k));
            float mk = k * scale;
            int pad = (int)Math.Ceiling(cell.Height * scale * 0.5f) + 4;
            int w = (int)Math.Ceiling(cell.Width * scale) + 2 * pad, h = (int)Math.Ceiling(cell.Height * scale) + 2 * pad;
            if (w <= 0 || h <= 0 || (long)w * h > 40000000L) return false;
            try
            {
                using (var bmp = new Bitmap(w, h, PixelFormat.Format24bppRgb))
                {
                    using (var bg = Graphics.FromImage(bmp))
                    {
                        bg.Clear(Color.White);
                        bg.PageUnit = GraphicsUnit.Pixel;
                        bg.SmoothingMode = SmoothingMode.AntiAlias;
                        bg.TextRenderingHint = g.TextRenderingHint;
                        Render.DrawLabel(bg, mk, t, new RectangleF(pad, pad, cell.Width * scale, cell.Height * scale), v);
                    }
                    var data = bmp.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadOnly, PixelFormat.Format24bppRgb);
                    int stride = data.Stride;
                    var buf = new byte[stride * h];
                    Marshal.Copy(data.Scan0, buf, 0, buf.Length);
                    bmp.UnlockBits(data);
                    int x0 = w, y0 = h, x1 = -1, y1 = -1;
                    for (int y = 0; y < h; y++)
                    {
                        int row = y * stride;
                        for (int x = 0; x < w; x++)
                        {
                            int p = row + x * 3;
                            // 진하기 절반 이상인 점만 잉크로 침
                            if (buf[p] + buf[p + 1] + buf[p + 2] < 3 * 128)
                            {
                                if (x < x0) x0 = x; if (x > x1) x1 = x;
                                if (y < y0) y0 = y; if (y > y1) y1 = y;
                            }
                        }
                    }
                    if (x1 < 0) return false;
                    ink = new RectangleF((x0 - pad) / scale, (y0 - pad) / scale, (x1 - x0 + 1) / scale, (y1 - y0 + 1) / scale);
                    return true;
                }
            }
            catch { return false; }
        }
    }
}

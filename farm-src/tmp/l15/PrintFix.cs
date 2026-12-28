using System;
using System.Drawing;
using System.Drawing.Printing;
using System.Runtime.InteropServices;

namespace LabelTool
{
    // 프린터로 바로 인쇄할 때 위치를 PDF와 똑같이 맞추기
    // 윈도우 프린터 그림판의 (0,0)은 종이 끝이 아니라 '인쇄 가능한 영역'의 시작점이라서,
    // 실제 프린터가 알려 주는 그 거리(PHYSICALOFFSET)만큼 빼 주어야 종이 끝 기준 위치가 됩니다.
    public static class PrintFix
    {
        [DllImport("gdi32.dll")] static extern int GetDeviceCaps(IntPtr hdc, int index);
        const int LOGPIXELSX = 88, LOGPIXELSY = 90, PHYSICALOFFSETX = 112, PHYSICALOFFSETY = 113;
        static float offX, offY;

        public static float Prepare(Graphics g, PrintPageEventArgs e)
        {
            float hx = e.PageSettings.HardMarginX * 0.254f, hy = e.PageSettings.HardMarginY * 0.254f;
            try
            {
                IntPtr hdc = g.GetHdc();
                try
                {
                    int px = GetDeviceCaps(hdc, PHYSICALOFFSETX), py = GetDeviceCaps(hdc, PHYSICALOFFSETY);
                    int dx = GetDeviceCaps(hdc, LOGPIXELSX), dy = GetDeviceCaps(hdc, LOGPIXELSY);
                    if (dx > 0 && dy > 0 && px >= 0 && py >= 0) { hx = px * 25.4f / dx; hy = py * 25.4f / dy; }
                }
                finally { g.ReleaseHdc(hdc); }
            }
            catch { }
            offX = hx; offY = hy;
            g.PageUnit = GraphicsUnit.Pixel;
            float k = g.DpiX / 25.4f;
            // 가로·세로 해상도가 다른 프린터(예: 600×1200)도 세로 길이가 맞도록
            if (g.DpiX > 0 && Math.Abs(g.DpiY - g.DpiX) > 0.5f) g.ScaleTransform(1f, g.DpiY / g.DpiX);
            return k;
        }
        public static float OffX() { return offX; }
        public static float OffY() { return offY; }
    }
}

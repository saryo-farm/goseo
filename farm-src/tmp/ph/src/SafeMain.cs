using System;
using System.IO;
using System.Reflection;
using System.Text;
using System.Windows.Forms;

namespace SaryoPhoto
{
    // 시작할 때 오류가 나면 조용히 꺼지지 않고, 무슨 오류인지 알려 주고 파일로 남김
    public static class SafeMain
    {
        static bool shown;

        [STAThread]
        public static int Main(string[] args)
        {
            try { FarmCalm.Calm.Init("cat"); } catch { }
            try { Application.SetUnhandledExceptionMode(UnhandledExceptionMode.CatchException); } catch { }
            Application.ThreadException += (s, e) => Report(e.Exception, false);
            AppDomain.CurrentDomain.UnhandledException += (s, e) => Report(e.ExceptionObject as Exception, true);
            try
            {
                var t = typeof(SafeMain).Assembly.GetType("SaryoPhoto.Program");
                var m = t.GetMethod("Main", BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic);
                object r = m.Invoke(null, m.GetParameters().Length == 0 ? null : new object[] { args });
                return r is int ? (int)r : 0;
            }
            catch (TargetInvocationException tie) { Report(tie.InnerException ?? tie, true); return 1; }
            catch (Exception ex) { Report(ex, true); return 1; }
        }

        static void Report(Exception ex, bool fatal)
        {
            if (ex == null) return;
            var sb = new StringBuilder();
            sb.AppendLine("사진 뷰어 & 보정 프로그램 오류  " + DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"));
            sb.AppendLine("Windows " + Environment.OSVersion.VersionString + " · .NET " + Environment.Version + (Environment.Is64BitProcess ? " · 64비트" : " · 32비트"));
            sb.AppendLine();
            sb.AppendLine(ex.ToString());
            string log = null;
            foreach (var dir in new[] { Path.GetDirectoryName(Application.ExecutablePath), Environment.GetFolderPath(Environment.SpecialFolder.Desktop), Path.GetTempPath() })
            {
                try { log = Path.Combine(dir, "사진뷰어보정프로그램_오류.txt"); File.AppendAllText(log, sb.ToString() + "\r\n\r\n", new UTF8Encoding(true)); break; }
                catch { log = null; }
            }
            if (shown && !fatal) return;
            shown = true;
            string first = ex.GetType().Name + ": " + ex.Message;
            string stack = ex.StackTrace ?? "";
            var lines = stack.Split('\n');
            string shortStack = string.Join("\n", lines, 0, Math.Min(6, lines.Length));
            try
            {
                MessageBox.Show((fatal ? "프로그램을 여는 중에 오류가 났습니다.\n" : "오류가 났습니다.\n") +
                    "이 창을 캡처해서 보내 주세요.\n\n" + first + "\n\n" + shortStack +
                    (log != null ? "\n\n오류 내용을 저장한 파일:\n" + log : ""), "사진 뷰어 & 보정 프로그램", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
            catch { }
        }
    }
}

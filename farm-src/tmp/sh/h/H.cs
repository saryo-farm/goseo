using System; using System.Collections.Generic; using System.Reflection; using System.Windows.Forms; using System.IO; using System.Linq;
static class H {
  [STAThread] static void Main(string[] a) {
    var f = new PdfJpg.MainForm(new string[0]);
    var tabs = typeof(PdfJpg.MainForm).GetField("tabs", BindingFlags.NonPublic|BindingFlags.Instance).GetValue(f);
    int step = 0;
    var t = new Timer { Interval = 2500 };
    t.Tick += (s, e) => {
      step++;
      if (step == 1) {
        tabs.GetType().GetProperty("SelectedIndex").SetValue(tabs, 1, null);
        var files = Directory.GetFiles(a[0], "*.pdf").OrderBy(x => x).ToList();
        typeof(PdfJpg.MainForm).GetMethod("AddPaths", BindingFlags.NonPublic|BindingFlags.Instance).Invoke(f, new object[] { files });
      }
      if (step == 3 && a.Length > 1 && a[1] == "skip") { foreach (Control c in All(f)) { var cb = c as CheckBox; if (cb != null && cb.Text.StartsWith("이미 꺼낸")) cb.Checked = true; } }
      if (step == 3) { if (a.Length > 1 && a[1] == "click") f.btnRun.PerformClick(); else PdfJpg.SheepBoost.Run(f); }
      if (step > 3) t.Stop();
    };
    t.Start();
    Application.Run(f);
  }
  static IEnumerable<Control> All(Control c) { foreach (Control x in c.Controls) { yield return x; foreach (var y in All(x)) yield return y; } }
}

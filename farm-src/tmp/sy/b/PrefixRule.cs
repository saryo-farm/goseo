using System;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Windows.Forms;

namespace SaryoTool
{
    // ① 파일을 폴더에 넣기 — "앞에서부터 N글자까지 같으면 한 폴더" 방법 (1.3에서 추가)
    // 예) N=14: D2026_P07_0633_0001, D2026_P07_0633_0002 → D2026_P07_0633 폴더
    //          D2026_P07_0630 → D2026_P07_0630 폴더
    public static class PrefixRule
    {
        public static bool Active;
        public static int Length = 14;
        static RadioButton rb;
        static NumericUpDown num;
        static Label example;
        static RadioButton[] others = new RadioButton[0];

        static string SettingsPath
        {
            get { return Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "SaryoTool", "prefix_rule.txt"); }
        }

        public static int Rule(int rule) { return Active ? 3 : rule; }

        public static string Key(string name)
        {
            if (name == null) return name;
            int n = Math.Max(1, Length);
            string k = name.Length <= n ? name : name.Substring(0, n);
            while (k.Length > 0) { char c = k[k.Length - 1]; if (c == '_' || c == '-' || c == ' ' || c == '.') k = k.Substring(0, k.Length - 1); else break; }
            return k.Length == 0 ? name : k;
        }

        public static void Attach(Form form)
        {
            try
            {
                RadioButton same = null;
                foreach (var c in All(form))
                {
                    var r = c as RadioButton;
                    if (r != null && r.Text.StartsWith("파일 이름 그대로 폴더 만들기")) { same = r; break; }
                }
                if (same == null || same.Parent == null) return;
                var flow = same.Parent;
                others = flow.Controls.OfType<RadioButton>().ToArray();

                var row = new FlowLayoutPanel { AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink, WrapContents = false, Margin = same.Margin, Padding = new Padding(0) };
                rb = new RadioButton { Text = "앞에서부터", AutoSize = true, Font = same.Font, Margin = new Padding(0, 3, 0, 0) };
                num = new NumericUpDown { Minimum = 1, Maximum = 200, Value = 14, Width = (int)(52 * same.Font.Height / 15f), Font = same.Font, Margin = new Padding(2, 0, 2, 0) };
                var tail = new Label { Text = "글자까지 같으면 한 폴더에 넣기", AutoSize = true, Font = same.Font, Margin = new Padding(0, 4, 0, 0) };
                row.Controls.Add(rb); row.Controls.Add(num); row.Controls.Add(tail);
                example = new Label { AutoSize = true, Font = same.Font, ForeColor = Color.FromArgb(110, 110, 110), Margin = new Padding(22, 0, 0, 4) };

                flow.Controls.Add(row);
                flow.Controls.Add(example);
                int at = flow.Controls.GetChildIndex(same) + 1;
                flow.Controls.SetChildIndex(row, at);
                flow.Controls.SetChildIndex(example, at + 1);

                // 「자동」에만 쓰이는 자릿수·마디 수 줄을 「자동」 바로 밑으로, 안쪽으로 들여서
                try
                {
                    RadioButton auto = null;
                    foreach (var o in others) if (o.Text.StartsWith("자동")) { auto = o; break; }
                    Control drow = null;
                    foreach (Control c in flow.Controls)
                    {
                        if (c is RadioButton || c == row || c == example) continue;
                        foreach (var d in All(c))
                        {
                            var l = d as Label;
                            if (l != null && l.Text.Contains("이미지 번호 자릿수")) { drow = c; break; }
                        }
                        if (drow != null) break;
                    }
                    if (auto != null && drow != null)
                    {
                        flow.Controls.SetChildIndex(drow, flow.Controls.GetChildIndex(auto) + 1);
                        var m = drow.Margin;
                        drow.Margin = new Padding(Math.Max(m.Left, (int)(20 * same.Font.Height / 15f)), m.Top, m.Right, Math.Max(m.Bottom, 4));
                        var ar = auto; var dr = drow;
                        dr.Enabled = ar.Checked;
                        ar.CheckedChanged += (s2, e2) => { dr.Enabled = ar.Checked; };
                    }
                }
                catch { }

                var tip = new ToolTip { AutoPopDelay = 20000 };
                string t = "파일 이름의 앞에서부터 이 글자 수까지가 같은 파일을 한 폴더에 모읍니다. (확장자 .jpg .pdf 는 세지 않음)\n" +
                           "예) 14글자: D2026_P07_0633_0001, D2026_P07_0633_0002 → D2026_P07_0633 폴더\n" +
                           "            D2026_P07_0630 → D2026_P07_0630 폴더\n" +
                           "끝에 _ 나 - 가 남으면 떼고 폴더 이름을 만듭니다.";
                tip.SetToolTip(rb, t); tip.SetToolTip(num, t); tip.SetToolTip(tail, t);

                Load();
                num.Value = Math.Max(num.Minimum, Math.Min(num.Maximum, Length));
                UpdateExample();

                rb.CheckedChanged += (s, e) =>
                {
                    Active = rb.Checked;
                    if (rb.Checked) foreach (var o in others) o.Checked = false;
                    Save();
                };
                foreach (var o in others)
                {
                    var oo = o;
                    oo.CheckedChanged += (s, e) => { if (oo.Checked && rb.Checked) rb.Checked = false; };
                }
                num.ValueChanged += (s, e) => { Length = (int)num.Value; UpdateExample(); Save(); if (!rb.Checked) rb.Checked = true; };
                num.Enter += (s, e) => { if (!rb.Checked) rb.Checked = true; };
                if (Active) rb.Checked = true;
            }
            catch { }
        }

        static void UpdateExample()
        {
            if (example == null) return;
            string a = "D2026_P07_0633_0001";
            example.Text = string.Format("예) {0} → {1} 폴더", a, Key(a));
        }

        static System.Collections.Generic.IEnumerable<Control> All(Control c)
        {
            foreach (Control x in c.Controls)
            {
                yield return x;
                foreach (var y in All(x)) yield return y;
            }
        }

        static void Load()
        {
            try
            {
                if (!File.Exists(SettingsPath)) return;
                foreach (var line in File.ReadAllLines(SettingsPath))
                {
                    var kv = line.Split(new[] { '=' }, 2);
                    if (kv.Length != 2) continue;
                    int v;
                    if (kv[0] == "on") Active = kv[1].Trim() == "1";
                    else if (kv[0] == "len" && int.TryParse(kv[1].Trim(), out v)) Length = v;
                }
            }
            catch { }
        }

        static void Save()
        {
            try
            {
                Directory.CreateDirectory(Path.GetDirectoryName(SettingsPath));
                File.WriteAllLines(SettingsPath, new[] { "on=" + (Active ? "1" : "0"), "len=" + Length });
            }
            catch { }
        }
    }
}

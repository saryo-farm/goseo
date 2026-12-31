# pub.il + sb.il → final.il : 새 기능 연결 + 판 올리기
import re
il = open('/tmp/sh/b/pub.il', encoding='utf-8').read()
sb = open('/tmp/sh/b/sb.il', encoding='utf-8').read()
VER_OLD, VER_NEW = '2.1', '2.3'

def cls_range(text, name):
    m = re.search(r'\n  \.class [^\n]* ' + re.escape(name) + r'\n', text)
    e = text.index('} // end of class PdfJpg.' + name, m.start())
    return m.start(), e

def method_range(text, cls, sigpat):
    a, b = cls_range(text, cls)
    m = re.search(r'\.method [^{]*?' + sigpat + r'[^{]*\{', text[a:b], re.S)
    s = a + m.start(); body = a + m.end()
    e = text.index('} // end of method', body)
    return s, body, e

def first_il(text, body):
    return text.index('IL_0000:', body)

H = 'call void PdfJpg.SheepBoost::'
B = 'call bool PdfJpg.SheepBoost::'
MEA = 'class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs'

# (a) MainForm 만들기 끝에서 Attach
s, body, e = method_range(il, 'MainForm', r"'\.ctor' \(string\[\] args\)")
seg = il[body:e]
rets = list(re.finditer(r'\n(\t\s*)(IL_[0-9a-f]+:  )ret \n', seg))
m = rets[-1]
seg = seg[:m.start()] + '\n' + m.group(1) + m.group(2) + 'ldarg.0\n\t' + H + 'Attach(class PdfJpg.MainForm)\n\tret \n' + seg[m.end():]
il = il[:body] + seg + il[e:]

# (b) [JPG로 바꾸기] → SheepBoost.Run
s, body, e = method_range(il, 'MainForm', r'default void Run \(\)')
k = first_il(il, body)
il = il[:k] + 'ldarg.0\n\t' + H + 'Run(class PdfJpg.MainForm)\n\tret\n\t' + il[k:]

# (c) PageView.OnPaint 의 ret 앞마다 화살표 그리기
s, body, e = method_range(il, 'PageView', r'void OnPaint \(class')
seg = il[body:e]
seg, n = re.subn(r'\n(\t\s*)(IL_[0-9a-f]+:  )ret \n', lambda m: '\n' + m.group(1) + m.group(2) + 'ldarg.0\n\tldarg.1\n\t' + H + 'PaintOverlay(class PdfJpg.PageView, class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs)\n\tret \n', seg)
assert n >= 1, 'OnPaint ret'
il = il[:body] + seg + il[e:]

# (d)(e)(f) 마우스
def prepend(cls, sig, code):
    global il
    s, body, e = method_range(il, cls, sig)
    k = first_il(il, body)
    il = il[:k] + code + il[k:]
prepend('PageView', r'void OnMouseDown \(class', 'ldarg.0\n\tldarg.1\n\t' + B + 'OverlayDown(class PdfJpg.PageView, ' + MEA + ')\n\tbrfalse SB_DOWN_GO\n\tret\n\tSB_DOWN_GO: ')
prepend('PageView', r'void OnMouseDoubleClick \(class', 'ldarg.0\n\tldarg.1\n\t' + B + 'OverlayDouble(class PdfJpg.PageView, ' + MEA + ')\n\tbrfalse SB_DBL_GO\n\tret\n\tSB_DBL_GO: ')
prepend('PageView', r'void OnMouseMove \(class', 'ldarg.0\n\tldarg.1\n\t' + H + 'OverlayMove(class PdfJpg.PageView, ' + MEA + ')\n\t')

# (g) 판 올리기
il = il.replace('(01 00 07 32 2E 31 2E 30 2E 30 00 00 )', '(01 00 07 32 2E 33 2E 30 2E 30 00 00 )').replace('.ver  2:1:0:0', '.ver  2:3:0:0')
def fix(m):
    raw = re.sub(r'//[^\n]*', '', m.group(1))
    b = bytes(int(h, 16) for h in re.findall(r'\b([0-9a-fA-F]{2})\b', raw))
    t = b[:len(b)//2*2].decode('utf-16le', 'replace')
    if ('프로그램 ' + VER_OLD in t) or ('v' + VER_OLD + ' ·' in t):
        nb = t.replace('프로그램 ' + VER_OLD, '프로그램 ' + VER_NEW).replace('v' + VER_OLD + ' ·', 'v' + VER_NEW + ' ·').encode('utf-16le') + (b[-1:] if len(b) % 2 else b'')
        fix.n += 1
        return 'ldstr bytearray (\n\t' + ' '.join('%02x' % x for x in nb) + ' )'
    return m.group(0)
fix.n = 0
il = re.sub(r'ldstr bytearray \(\s*(.*?)\)', fix, il, flags=re.S)
print('version strings', fix.n)

# 새 class 붙이기 (같은 어셈블리이므로 [PdfJpg] 떼기)
k = min(x for x in (sb.find('\n.namespace'), sb.find('\n  .class'), sb.find('\n.class')) if x >= 0)
body = sb[k:].replace('[PdfJpg]', '')
import sys; sys.path.insert(0, '/tmp/calm'); import apply as calm
il = calm.apply_all(il, 'sheep')
open('/tmp/sh/b/final.il', 'w', encoding='utf-8').write(il + '\n' + body + calm.calm_body())

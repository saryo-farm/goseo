# base.il → pub.il : 새 코드(SheepBoost)가 쓰는 필드·메서드를 public 으로
import re, sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src, encoding='utf-8').read().split('\n')
want = {
  'MainForm': {'fields': ['lv','lblStatus','prog','btnRun','btnOpen','rbBeside','rbChosen','txtOut','numDigits','numStart','numQuality','tip','items','editor','busy'],
               'methods': ['Btn','UpdateRow','SaveSettings','RefreshList']},
  'EditorPanel': {'fields': ['strip','view','lblInfo','lblStatus','bUndo','bCrop'], 'methods': ['Btn']},
  'PageView': {'fields': ['ed'], 'methods': []},
  'Extractor': {'fields': [], 'methods': ['DoPage','ReadAll']},
  'PdfDoc': {'fields': ['Encrypted'], 'methods': []},
}
cls = None; depth = 0; stack = []
done = []
for i, l in enumerate(L):
    m = re.match(r'\s*\.class .*?(\S+)\s*$', l)
    if m and not l.strip().startswith('//'):
        stack.append(m.group(1)); cls = m.group(1)
    if re.match(r'\s*\} // end of class', l):
        if stack: stack.pop()
        cls = stack[-1] if stack else None
    if cls in want and len(stack) == (2 if cls in ('MainForm','EditorPanel','PageView','Extractor','PdfDoc') and False else len(stack)):
        w = want[cls]
        fm = re.match(r'(\s*\.field\s+)(private|assembly|family)(\s.*\s)(\S+)\s*$', l)
        if fm and fm.group(4) in w['fields'] and stack[-1] == cls:
            L[i] = fm.group(1) + 'public' + fm.group(3) + fm.group(4); done.append(cls + '.' + fm.group(4))
        mm = re.match(r'(\s*\.method\s+)(private|assembly|family)(\b.*)$', l)
        if mm and stack[-1] == cls:
            nxt = l + ' ' + L[i+1]
            for name in w['methods']:
                if re.search(r'\s' + re.escape(name) + r'\s*\(', nxt):
                    L[i] = mm.group(1) + 'public' + mm.group(3); done.append(cls + '.' + name + '()')
open(dst, 'w', encoding='utf-8').write('\n'.join(L))
print('public:', len(done), sorted(set(done)))

# 차분한 모양 연결: 각 프로그램 빌드 스크립트에서 import 해서 씀
import re
CALM_IL = '/tmp/calm/src/calm.il'

def calm_body():
    s = open(CALM_IL, encoding='utf-8').read()
    return '\n' + s[s.index('.namespace FarmCalm'):]

def first_point(il, body):
    # 메서드 본문의 첫 명령 자리 (try 블록 안이면 그 앞)
    k = il.index('IL_0000:', body)
    t = il.find('.try', body)
    if 0 <= t < k:
        k = il.rfind('\n', 0, t) + 1
    return k

def _method(il, cls_full, sigpat):
    # cls_full 예: 'Themed.Th' → '} // end of class Themed.Th'
    short = cls_full.split('.')[-1]
    m = re.search(r'\n\s*\.class [^\n]* ' + re.escape(short) + r'\n', il)
    while m and ('} // end of class ' + cls_full) not in il[m.start(): il.find('} // end of class ' + cls_full, m.start()) + 60]:
        m = re.search(r'\n\s*\.class [^\n]* ' + re.escape(short) + r'\n', il[m.end():])
    a = m.start(); b = il.index('} // end of class ' + cls_full, a)
    mm = re.search(r'\.method [^{]*?' + sigpat + r'[^{]*\{', il[a:b], re.S)
    body = a + mm.end()
    return a + mm.start(), body, il.index('} // end of method', body)

def patch_th_resource(il):
    s, body, e = _method(il, 'Themed.Th', r'Resource \(string')
    k = first_point(il, body)
    code = ('ldarg.0\n\tcall class [System.Drawing]System.Drawing.Image FarmCalm.Calm::Res(string)\n\tdup\n\tbrfalse CALM_RES_SKIP\n\tret\n'
            '\tCALM_RES_SKIP: pop\n\tldarg.0\n\tcall string FarmCalm.Calm::Plain(string)\n\tstarg.s 0\n\t')
    return il[:k] + code + il[k:]

def tag_head(il):
    out = []; n = 0
    lines = il.split('\n')
    for i, l in enumerate(lines):
        if 'ldstr "badge.png"' in l and any("Themed.HeaderPanel::'.ctor'" in x for x in lines[i:i + 40]):
            l = l.replace('ldstr "badge.png"', 'ldstr "badge.png|head"'); n += 1
        out.append(l)
    assert n >= 1, 'no header badge'
    return '\n'.join(out)

def add_init(il, kind):
    i = il.index('.entrypoint')
    k = first_point(il, i)
    return il[:k] + 'ldstr "' + kind + '"\n\tcall void FarmCalm.Calm::Init(string)\n\t' + il[k:]

def patch_th_setters(il):
    # Th 안에서 색을 정하는 메서드(.cctor 빼고)가 끝날 때마다 차분한 색을 다시 덮어씀
    short = 'Th'
    m = re.search(r'\n\s*\.class [^\n]* Th\n', il)
    a = m.start(); b = il.index('} // end of class Themed.Th', a)
    seg = il[a:b]; out = []; pos = 0; n = 0
    for mm in re.finditer(r'\.method [^{]*?\{', seg, re.S):
        if "'.cctor'" in mm.group(0): continue
        body = mm.end(); end = seg.index('} // end of method', body)
        if 'stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::' not in seg[body:end]: continue
        part = seg[body:end]
        part2, k = re.subn(r'\n(\t\s*)(IL_[0-9a-f]+:  )ret \n', lambda x: '\n' + x.group(1) + x.group(2) + 'call void FarmCalm.Calm::Reapply()\n\tret \n', part)
        out.append(seg[pos:body]); out.append(part2); pos = end; n += k
    out.append(seg[pos:])
    assert n >= 1, 'no Th setter'
    return il[:a] + ''.join(out) + il[b:]

def patch_outside_th_sets(il):
    # Th 밖(MainForm 등)에서 Th 색을 직접 바꾸는 곳 바로 뒤에서도 다시 덮어씀
    a = re.search(r'\n\s*\.class [^\n]* Th\n', il).start(); b = il.index('} // end of class Themed.Th', a)
    def sub(text):
        return re.sub(r'(\n[^\n]*stsfld valuetype \[System.Drawing\]System.Drawing.Color Themed.Th::\w+[^\n]*)', r'\1\n\tcall void FarmCalm.Calm::Reapply()', text)
    return sub(il[:a]) + il[a:b] + sub(il[b:])

def apply_all(il, kind):
    il = patch_outside_th_sets(il)
    il = patch_th_setters(il)
    il = patch_th_resource(il)
    il = tag_head(il)
    il = add_init(il, kind)
    return il


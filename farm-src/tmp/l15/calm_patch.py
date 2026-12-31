# final2.il(라벨 1.6) → final3.il(1.7): 차분한 모양 연결 + 판 올리기
import re, sys
sys.path.insert(0, '/tmp/calm'); import apply as calm
il = open('/tmp/l15/final2.il', encoding='utf-8').read()
il = il.replace('(01 00 07 31 2E 36 2E 30 2E 30 00 00 )', '(01 00 07 31 2E 37 2E 30 2E 30 00 00 )').replace('.ver  1:6:0:0', '.ver  1:7:0:0')
il = il.replace('.field public static literal  string Version = "1.6"', '.field public static literal  string Version = "1.7"')
def fix(m):
    raw = re.sub(r'//[^\n]*', '', m.group(1))
    b = bytes(int(h, 16) for h in re.findall(r'\b([0-9a-fA-F]{2})\b', raw))
    t = b[:len(b)//2*2].decode('utf-16le', 'replace')
    if '프로그램 1.6' in t or 'v1.6 ·' in t:
        nb = t.replace('프로그램 1.6', '프로그램 1.7').replace('v1.6 ·', 'v1.7 ·').encode('utf-16le') + (b[-1:] if len(b) % 2 else b'')
        return 'ldstr bytearray (\n\t' + ' '.join('%02x' % x for x in nb) + ' )'
    return m.group(0)
il = re.sub(r'ldstr bytearray \(\s*(.*?)\)', fix, il, flags=re.S)
il = calm.apply_all(il, 'foal')
open('/tmp/l15/final3.il', 'w', encoding='utf-8').write(il + calm.calm_body())

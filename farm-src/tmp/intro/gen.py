import cairocffi as cairo, math, os, wave, struct, random
from PIL import Image
S = 2
OUT = '/tmp/intro/res'
os.makedirs(OUT, exist_ok=True)
W, H = 760, 540
FONT = 'NanumSquareRound'

def surf(w, h):
    s = cairo.ImageSurface(cairo.FORMAT_ARGB32, int(w * S), int(h * S))
    c = cairo.Context(s); c.scale(S, S); return s, c

def hexc(h, a=1.0):
    h = h.lstrip('#'); return tuple(int(h[i:i+2], 16) / 255 for i in (0, 2, 4)) + (a,)

def rrect(c, x, y, w, h, r):
    c.new_sub_path()
    c.arc(x + w - r, y + r, r, -math.pi/2, 0); c.arc(x + w - r, y + h - r, r, 0, math.pi/2)
    c.arc(x + r, y + h - r, r, math.pi/2, math.pi); c.arc(x + r, y + r, r, math.pi, 1.5*math.pi); c.close_path()

def text(c, s, x, y, size, color, bold=True, anchor='c'):
    c.select_font_face(FONT, cairo.FONT_SLANT_NORMAL, cairo.FONT_WEIGHT_BOLD if bold else cairo.FONT_WEIGHT_NORMAL)
    c.set_font_size(size)
    xb, yb, tw, th, xa, ya = c.text_extents(s)
    fe = c.font_extents()
    if anchor == 'c': px = x - tw/2 - xb
    elif anchor == 'l': px = x - xb
    else: px = x - tw - xb
    py = y + (fe[0] - fe[1]) / 2
    c.move_to(px, py); c.set_source_rgba(*color); c.show_text(s)
    return tw

def tw(s, size, bold=True):
    s0, c = surf(4, 4)
    c.select_font_face(FONT, cairo.FONT_SLANT_NORMAL, cairo.FONT_WEIGHT_BOLD if bold else cairo.FONT_WEIGHT_NORMAL)
    c.set_font_size(size); return c.text_extents(s)[2]

def save(s, name): s.write_to_png(os.path.join(OUT, name + '.png'))

# ---------------- background ----------------
s, c = surf(W, H)
g = cairo.LinearGradient(0, 0, 0, 300)
g.add_color_stop_rgba(0, *hexc('#F8D3B8')); g.add_color_stop_rgba(1, *hexc('#FDF0E2'))
c.rectangle(0, 0, W, 310); c.set_source(g); c.fill()
# sun
for r, a in [(70, .10), (52, .16), (40, .25)]:
    c.arc(640, 92, r, 0, 2*math.pi); c.set_source_rgba(*hexc('#FFE08A', a)); c.fill()
c.arc(640, 92, 30, 0, 2*math.pi); c.set_source_rgba(*hexc('#FFD45C')); c.fill()
# far hills
c.move_to(0, 300)
c.curve_to(120, 215, 260, 215, 390, 290); c.curve_to(480, 235, 640, 205, 760, 280)
c.line_to(760, 320); c.line_to(0, 320); c.close_path(); c.set_source_rgba(*hexc('#BFDD97')); c.fill()
c.move_to(0, 300); c.curve_to(200, 255, 420, 270, 560, 295); c.curve_to(650, 280, 720, 270, 760, 290)
c.line_to(760, 330); c.line_to(0, 330); c.close_path(); c.set_source_rgba(*hexc('#A6D27C')); c.fill()
# ground
g = cairo.LinearGradient(0, 305, 0, H)
g.add_color_stop_rgba(0, *hexc('#94C96A')); g.add_color_stop_rgba(1, *hexc('#7DB957'))
c.rectangle(0, 305, W, H); c.set_source(g); c.fill()
# fences (behind barn)
def fence(x0, x1, y):
    c.set_source_rgba(*hexc('#FFF8EE'))
    for yy in (y + 14, y + 30):
        rrect(c, x0, yy, x1 - x0, 6, 3); c.fill()
    x = x0 + 4
    while x < x1 - 8:
        c.move_to(x, y + 8); c.line_to(x + 6, y); c.line_to(x + 12, y + 8); c.line_to(x + 12, y + 46); c.line_to(x, y + 46); c.close_path(); c.fill()
        x += 24
fence(-6, 250, 268); fence(510, 770, 268)
# path from barn door
g = cairo.LinearGradient(0, 322, 0, H)
g.add_color_stop_rgba(0, *hexc('#EBD6A3')); g.add_color_stop_rgba(1, *hexc('#E2C88C'))
c.move_to(380 - 52, 322); c.line_to(380 + 52, 322); c.curve_to(400 + 40, 420, 440, 470, 470, H); c.line_to(290, H); c.curve_to(320, 470, 320, 420, 380 - 52, 322); c.close_path()
c.set_source(g); c.fill()
# grass tufts & flowers
random.seed(7)
for i in range(60):
    x = random.uniform(10, 750); y = random.uniform(330, 530)
    if 280 < x < 480 and y > 330: continue
    c.set_source_rgba(*hexc('#6FAA4A', .8)); c.set_line_width(2); c.set_line_cap(cairo.LINE_CAP_ROUND)
    for dx in (-4, 0, 4):
        c.move_to(x + dx * .5, y); c.line_to(x + dx, y - 7 - abs(dx) * .3); c.stroke()
for i in range(26):
    x = random.uniform(15, 745); y = random.uniform(335, 525)
    if 280 < x < 480: continue
    col = random.choice(['#FFFFFF', '#FFD9E0', '#FFE98F'])
    for k in range(5):
        a = k * 2 * math.pi / 5
        c.arc(x + 3.2 * math.cos(a), y + 3.2 * math.sin(a), 2.6, 0, 2*math.pi); c.set_source_rgba(*hexc(col)); c.fill()
    c.arc(x, y, 2, 0, 2*math.pi); c.set_source_rgba(*hexc('#F4B740')); c.fill()
save(s, 'bg')

# ---------------- cloud ----------------
s, c = surf(120, 50)
c.set_source_rgba(1, 1, 1, .92)
for (x, y, r) in [(30, 32, 18), (55, 22, 22), (82, 28, 19), (100, 35, 13), (18, 38, 11)]:
    c.arc(x, y, r, 0, 2*math.pi); c.fill()
rrect(c, 10, 32, 100, 16, 8); c.fill()
save(s, 'cloud')

# ---------------- barn (body, without doors) ----------------
BW, BH = 250, 236
s, c = surf(BW, BH)
RED, RED2, ROOF, TRIM = hexc('#E2685A'), hexc('#D25A4D'), hexc('#C94B40'), hexc('#FFF8EE')
# body
c.rectangle(10, 96, 230, BH - 96); c.set_source_rgba(*RED); c.fill()
c.set_source_rgba(*RED2); c.set_line_width(1.6)
for x in range(26, 240, 16):
    c.move_to(x, 100); c.line_to(x, BH); c.stroke()
# roof (gambrel)
pts = [(-2, 112), (28, 50), (125, 6), (222, 50), (252, 112)]
c.move_to(*pts[0]);  [c.line_to(*p) for p in pts[1:]]; c.close_path()
c.set_source_rgba(*ROOF); c.fill_preserve()
c.set_source_rgba(*TRIM); c.set_line_width(7); c.set_line_join(cairo.LINE_JOIN_ROUND); c.stroke()
# roof inner face (body triangle area)
c.move_to(16, 108); c.line_to(36, 60); c.line_to(125, 18); c.line_to(214, 60); c.line_to(234, 108); c.close_path()
c.set_source_rgba(*hexc('#E57466')); c.fill()
# loft window
c.arc(125, 66, 21, 0, 2*math.pi); c.set_source_rgba(*TRIM); c.fill()
c.arc(125, 66, 16, 0, 2*math.pi); c.set_source_rgba(*hexc('#F7CF5E')); c.fill()
c.set_source_rgba(*hexc('#E3AE3A')); c.set_line_width(3)
c.move_to(109, 66); c.line_to(141, 66); c.stroke()
# heart
def heart(c, x, y, r, col):
    c.move_to(x, y + r * .9)
    c.curve_to(x - r * 1.4, y - r * .1, x - r * .6, y - r * 1.2, x, y - r * .35)
    c.curve_to(x + r * .6, y - r * 1.2, x + r * 1.4, y - r * .1, x, y + r * .9); c.close_path()
    c.set_source_rgba(*col); c.fill()
heart(c, 214, 28, 11, hexc('#F06B78'))
# sign
rrect(c, 58, 102, 134, 30, 9); c.set_source_rgba(*hexc('#7A4A2C')); c.fill()
rrect(c, 60, 104, 130, 26, 8); c.set_source_rgba(*hexc('#FBD46B')); c.fill()
text(c, '사료를 주세요!', 125, 117, 15.5, hexc('#6B3E22'))
# doorway
DX, DY, DW, DH = 70, 142, 110, 94
c.rectangle(DX - 5, DY - 5, DW + 10, DH + 5); c.set_source_rgba(*TRIM); c.fill()
g = cairo.LinearGradient(0, DY, 0, DY + DH)
g.add_color_stop_rgba(0, *hexc('#3E261C')); g.add_color_stop_rgba(1, *hexc('#6A4128'))
c.rectangle(DX, DY, DW, DH); c.set_source(g); c.fill()
# warm glow inside
rg = cairo.RadialGradient(125, DY + DH - 10, 4, 125, DY + DH - 10, 70)
rg.add_color_stop_rgba(0, *hexc('#FFD27A', .85)); rg.add_color_stop_rgba(1, *hexc('#FFB45A', 0))
c.rectangle(DX, DY, DW, DH); c.set_source(rg); c.fill()
# hay bales
for (x, w) in [(DX + 2, 30), (DX + DW - 32, 30)]:
    rrect(c, x, DY + DH - 20, w, 20, 4); c.set_source_rgba(*hexc('#E8C066')); c.fill()
    c.set_source_rgba(*hexc('#C99B3E')); c.set_line_width(1.4)
    c.move_to(x + w * .33, DY + DH - 19); c.line_to(x + w * .33, DY + DH); c.stroke()
    c.move_to(x + w * .66, DY + DH - 19); c.line_to(x + w * .66, DY + DH); c.stroke()
c.rectangle(DX, DY + DH - 3, DW, 3); c.set_source_rgba(*hexc('#C9A35A')); c.fill()
save(s, 'barn')

# ---------------- door (left; right is mirrored in code) ----------------
s, c = surf(55, 94)
c.rectangle(0, 0, 55, 94); c.set_source_rgba(*hexc('#E8705F')); c.fill()
c.set_source_rgba(*hexc('#D65E4E')); c.set_line_width(1.4)
for x in range(11, 55, 11):
    c.move_to(x, 0); c.line_to(x, 94); c.stroke()
c.set_source_rgba(*TRIM); c.set_line_width(5); c.rectangle(2.5, 2.5, 50, 89); c.stroke()
c.set_line_width(5); c.set_line_cap(cairo.LINE_CAP_ROUND)
c.move_to(6, 6); c.line_to(49, 88); c.stroke(); c.move_to(49, 6); c.line_to(6, 88); c.stroke()
c.arc(48, 49, 3, 0, 2*math.pi); c.set_source_rgba(*hexc('#8A5A3A')); c.fill()
save(s, 'door')

# ---------------- light spill ----------------
s, c = surf(300, 110)
g = cairo.LinearGradient(0, 0, 0, 110)
g.add_color_stop_rgba(0, *hexc('#FFE39A', .75)); g.add_color_stop_rgba(1, *hexc('#FFE39A', 0))
c.move_to(150 - 55, 0); c.line_to(150 + 55, 0); c.line_to(300, 110); c.line_to(0, 110); c.close_path()
c.set_source(g); c.fill()
save(s, 'light')

# ---------------- speech bubbles ----------------
def burst(name, label, size, col, txtcol):
    w = tw(label, size) + size * 1.6; h = size * 2.2
    pad = 14
    s, c = surf(w + pad * 2, h + pad * 2)
    cx, cy = (w + pad * 2) / 2, (h + pad * 2) / 2
    n = 12
    c.move_to(cx + (w / 2 + 10), cy)
    for i in range(1, n * 2 + 1):
        a = i * math.pi / n
        rx, ry = (w / 2 + 10, h / 2 + 10) if i % 2 == 0 else (w / 2 - 2, h / 2 - 2)
        c.line_to(cx + rx * math.cos(a), cy + ry * math.sin(a))
    c.close_path(); c.set_source_rgba(*hexc('#FFFFFF')); c.fill_preserve()
    c.set_source_rgba(*col); c.set_line_width(3); c.set_line_join(cairo.LINE_JOIN_ROUND); c.stroke()
    text(c, label, cx, cy, size, txtcol)
    save(s, name)
burst('pong', '퐁!', 26, hexc('#F2A23A'), hexc('#E2685A'))

def bubble(name, label, size):
    w = tw(label, size) + 26; h = size + 18
    s, c = surf(w + 8, h + 16)
    rrect(c, 4, 4, w, h, h / 2); c.set_source_rgba(1, 1, 1, .96); c.fill_preserve()
    c.set_source_rgba(*hexc('#C9A88A')); c.set_line_width(2); c.stroke()
    c.move_to(18, h + 2); c.line_to(14, h + 14); c.line_to(30, h + 2); c.set_source_rgba(1, 1, 1, .96); c.fill()
    text(c, label, 4 + w / 2, 4 + h / 2, size, hexc('#7A4A2C'))
    save(s, name)
bubble('creak', '끼이익~', 16)
bubble('creak2', '덜컹덜컹', 15)

# ---------------- name chips ----------------
names = [('rabbit', '토끼', '용량 맞춤', '#D8A8AE'), ('dog', '강아지', '파일 정리', '#9ECCA4'),
         ('cat', '고양이', '사진 보정', '#BCAAE2'), ('sheep', '양', 'PDF·JPG', '#F0D07C'), ('foal', '망아지', '라벨 인쇄', '#BCE4D2')]
for key, nm, role, col in names:
    w = max(tw(nm, 14), tw(role, 11, False)) + 34; h = 40
    s, c = surf(w + 4, h + 4)
    rrect(c, 2, 2, w, h, 12); c.set_source_rgba(1, 1, 1, .95); c.fill_preserve()
    c.set_source_rgba(*hexc(col)); c.set_line_width(2.2); c.stroke()
    c.arc(15, 15, 4.5, 0, 2*math.pi); c.set_source_rgba(*hexc(col)); c.fill()
    text(c, nm, 2 + w / 2 + 6, 15, 14, hexc('#5A3A2A'))
    text(c, role, 2 + w / 2, 31, 11, hexc('#8A7468'), bold=False)
    save(s, 'chip_' + key)

# ---------------- ribbon ----------------
label = '우리들의 동물농장'
tws = tw(label, 27)
w = tws + 70; h = 50
s, c = surf(w + 80, h + 24)
ox = 40
for side in (0, 1):
    x = ox - 30 if side == 0 else ox + w - 10
    c.move_to(x, 18); c.line_to(x + 40, 18); c.line_to(x + 40, h + 18); c.line_to(x, h + 18)
    c.line_to(x + (12 if side == 0 else 28), 18 + (h) / 2 + 0) if False else None
    c.close_path(); c.set_source_rgba(*hexc('#B8463D')); c.fill()
    # notch
    nx = x if side == 0 else x + 40
    c.move_to(nx, 18); c.line_to(nx + (14 if side == 0 else -14), 18 + h / 2); c.line_to(nx, h + 18); c.close_path()
    c.set_operator(cairo.OPERATOR_CLEAR); c.fill(); c.set_operator(cairo.OPERATOR_OVER)
# fold shadows
for x0 in (ox, ox + w):
    c.move_to(x0, h + 10); c.line_to(x0 + (-10 if x0 == ox else 10), h + 18); c.line_to(x0, h + 18); c.close_path()
    c.set_source_rgba(*hexc('#8E3029')); c.fill()
rrect(c, ox, 8, w, h + 2, 6); c.set_source_rgba(*hexc('#E2685A')); c.fill()
rrect(c, ox + 5, 13, w - 10, h - 8, 4); c.set_source_rgba(*hexc('#FFF8EE', .55)); c.set_line_width(1.6); c.set_dash([5, 4]); c.stroke(); c.set_dash([])
text(c, label, ox + w / 2, 8 + (h + 2) / 2, 27, hexc('#FFFFFF'))
save(s, 'ribbon')

# ---------------- buttons & small texts ----------------
def pill(name, label, size, bg, fg, w, h, border=None):
    s, c = surf(w + 6, h + 8)
    rrect(c, 3, 5, w, h, h / 2); c.set_source_rgba(0, 0, 0, .12); c.fill()
    rrect(c, 3, 2, w, h, h / 2); c.set_source_rgba(*hexc(bg)); c.fill_preserve()
    if border: c.set_source_rgba(*hexc(border)); c.set_line_width(1.6); c.stroke()
    else: c.new_path()
    text(c, label, 3 + w / 2, 2 + h / 2, size, hexc(fg))
    save(s, name)
pill('btn_go', '풀어 주기!', 17, '#E2685A', '#FFFFFF', 156, 42)
pill('btn_go_h', '풀어 주기!', 17, '#EE7E70', '#FFFFFF', 156, 42)
pill('btn_no', '다음에 할게요', 13.5, '#FFFFFF', '#8A7468', 118, 42, '#E0CFC2')
pill('btn_no_h', '다음에 할게요', 13.5, '#FFF4EC', '#6B5246', 118, 42, '#D6B9A6')

def label_img(name, s_, size, col, bold=False):
    w = tw(s_, size, bold) + 8; h = size + 10
    s, c = surf(w, h); text(c, s_, 4, h / 2, size, hexc(col), bold, 'l'); save(s, name)
def card(name, lines, size):
    w = max(tw(l, sz, b) for l, sz, col, b in lines) + 28
    h = sum(sz + 6 for l, sz, col, b in lines) + 12
    s, c = surf(w + 4, h + 4)
    rrect(c, 2, 2, w, h, 12); c.set_source_rgba(1, 1, 1, .9); c.fill()
    y = 8
    for l, sz, col, b in lines:
        text(c, l, 16, y + (sz + 6) / 2 + 1, sz, hexc(col), b, 'l'); y += sz + 6
    save(s, name)
card('note', [('내 문서에 농장을 짓고, 바탕 화면에 헛간 문을 달아 둘게요.', 13.5, '#5A3A2A', True),
              ('관리자 권한은 필요 없어요', 12, '#8A7468', False)], 13)
card('hint', [('아무 곳이나 누르면 바로 넘어가요', 13, '#6B5246', True)], 13)
label_img('note2', ' ', 11, '#FFFFFF')

# ---------------- animals: scale 2x sprites to target heights ----------------
targets = {'rabbit': 104, 'dog': 86, 'cat': 96, 'sheep': 76, 'foal': 100}
for k, th in targets.items():
    im = Image.open(f'/tmp/intro/src/{k}_cut.png')
    h = th * S; w = round(im.width * h / im.height)
    im.resize((w, h), Image.LANCZOS).save(os.path.join(OUT, 'a_' + k + '.png'))

# ---------------- sounds ----------------
def wav(name, samples, sr=22050):
    with wave.open(os.path.join(OUT, name + '.wav'), 'wb') as f:
        f.setnchannels(1); f.setsampwidth(2); f.setframerate(sr)
        f.writeframes(b''.join(struct.pack('<h', int(max(-1, min(1, v)) * 32767)) for v in samples))
def pop(f0, dur=0.16, vol=0.32, sr=22050):
    out = []; ph = 0
    for i in range(int(dur * sr)):
        t = i / sr
        f = f0 * (0.55 + 0.9 * math.exp(-t * 38))
        ph += 2 * math.pi * f / sr
        env = (1 - math.exp(-t * 900)) * math.exp(-t * 26)
        out.append(vol * env * (math.sin(ph) + 0.25 * math.sin(2 * ph)))
    return out
for i, f0 in enumerate([523, 659, 784, 880, 1047]):
    wav(f'pop{i}', pop(f0))
def chime(sr=22050):
    out = [0.0] * int(1.0 * sr)
    for (f, st) in [(784, 0.0), (1047, 0.13), (1319, 0.26)]:
        for i in range(int(0.7 * sr)):
            t = i / sr; j = int(st * sr) + i
            if j < len(out):
                out[j] += 0.16 * math.exp(-t * 5) * (1 - math.exp(-t * 400)) * (math.sin(2 * math.pi * f * t) + 0.3 * math.sin(4 * math.pi * f * t))
    return out
wav('chime', chime())
def creak(sr=22050):
    out = []; ph = 0
    dur = 0.55
    for i in range(int(dur * sr)):
        t = i / sr
        f = 190 + 120 * t + 18 * math.sin(2 * math.pi * 9 * t)
        ph += 2 * math.pi * f / sr
        saw = ((ph / (2 * math.pi)) % 1) * 2 - 1
        env = min(1, t * 25) * min(1, (dur - t) * 8)
        out.append(0.09 * env * saw * (0.6 + 0.4 * math.sin(2 * math.pi * 31 * t)))
    return out
wav('creak', creak())
print('ok', sorted(os.listdir(OUT)))

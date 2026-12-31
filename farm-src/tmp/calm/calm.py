# 귀여운 모양 스크린샷 → 차분한 모양 시안 (색 바꾸기 + 동물 그림을 무늬 없는 아이콘으로 + 모양 전환 단추)
import numpy as np, math, cairocffi as cairo
from PIL import Image
from scipy import ndimage

SLATE = (63, 88, 115)
SRC = '/tmp/calm/shots/'
OUT = '/tmp/calm/out/'
import os; os.makedirs(OUT, exist_ok=True)

ACCENT = {'rabbit': (206, 124, 134), 'dog': (110, 166, 122), 'cat': (152, 130, 196), 'sheep': (216, 172, 74), 'foal': (108, 146, 214)}

def recolor(a):
    a = a.astype(np.float32) / 255
    mx = a.max(-1); mn = a.min(-1)
    sat = np.where(mx > 0, (mx - mn) / np.maximum(mx, 1e-6), 0)
    gray = (0.299 * a[..., 0] + 0.587 * a[..., 1] + 0.114 * a[..., 2])
    # 무채색 쪽: 따뜻한 크림색 → 차가운 중성 회색
    neutral = np.stack([gray - 0.010, gray - 0.002, gray + 0.012], -1)
    # 색 있는 쪽: 색상을 남색(슬레이트)으로, 채도는 낮추고 조금 어둡게
    h = 213 / 360.0
    s2 = np.clip(sat * 0.55, 0, 0.40)
    v2 = mx * np.where(sat > 0.25, 0.80, 0.92)
    i = int(h * 6); f = h * 6 - i
    p = v2 * (1 - s2); q = v2 * (1 - f * s2); t = v2 * (1 - (1 - f) * s2)
    # h=213° → i=3: (p, q, v)
    tint = np.stack([p, q, v2], -1)
    w = np.clip((sat - 0.06) / 0.10, 0, 1)[..., None]
    out = neutral * (1 - w) + tint * w
    return (np.clip(out, 0, 1) * 255).astype(np.uint8)

def glyph(c, kind, cx, cy, s, col, lw):
    c.set_source_rgb(*[x / 255 for x in col]); c.set_line_width(lw)
    c.set_line_cap(cairo.LINE_CAP_ROUND); c.set_line_join(cairo.LINE_JOIN_ROUND)
    def rr(x, y, w, h, r):
        c.new_sub_path(); c.arc(x + w - r, y + r, r, -math.pi / 2, 0); c.arc(x + w - r, y + h - r, r, 0, math.pi / 2)
        c.arc(x + r, y + h - r, r, math.pi / 2, math.pi); c.arc(x + r, y + r, r, math.pi, 1.5 * math.pi); c.close_path()
    if kind == 'rabbit':      # 용량 줄이기: 큰 네모 안으로 모이는 화살표
        rr(cx - s * .55, cy - s * .55, s * 1.1, s * 1.1, s * .12); c.stroke()
        for dx, dy in [(-1, -1), (1, 1)]:
            x0, y0 = cx + dx * s * .42, cy + dy * s * .42; x1, y1 = cx + dx * s * .1, cy + dy * s * .1
            c.move_to(x0, y0); c.line_to(x1, y1); c.stroke()
            c.move_to(x1 + dx * s * .2, y1); c.line_to(x1, y1); c.line_to(x1, y1 + dy * s * .2); c.stroke()
    elif kind == 'dog':       # 폴더
        c.move_to(cx - s * .6, cy - s * .35); c.line_to(cx - s * .15, cy - s * .35); c.line_to(cx - s * .02, cy - s * .2)
        c.line_to(cx + s * .6, cy - s * .2); c.line_to(cx + s * .6, cy + s * .45); c.line_to(cx - s * .6, cy + s * .45); c.close_path(); c.stroke()
        c.move_to(cx - s * .6, cy - s * .05); c.line_to(cx + s * .6, cy - s * .05); c.stroke()
    elif kind == 'cat':       # 사진
        rr(cx - s * .6, cy - s * .45, s * 1.2, s * .9, s * .1); c.stroke()
        c.move_to(cx - s * .45, cy + s * .3); c.line_to(cx - s * .12, cy - s * .05); c.line_to(cx + s * .1, cy + s * .15)
        c.line_to(cx + s * .25, cy + s * .02); c.line_to(cx + s * .45, cy + s * .3); c.stroke()
        c.arc(cx + s * .25, cy - s * .2, s * .09, 0, 2 * math.pi); c.stroke()
    elif kind == 'sheep':     # PDF 문서
        c.move_to(cx - s * .42, cy - s * .58); c.line_to(cx + s * .15, cy - s * .58); c.line_to(cx + s * .42, cy - s * .3)
        c.line_to(cx + s * .42, cy + s * .58); c.line_to(cx - s * .42, cy + s * .58); c.close_path(); c.stroke()
        c.move_to(cx + s * .15, cy - s * .58); c.line_to(cx + s * .15, cy - s * .3); c.line_to(cx + s * .42, cy - s * .3); c.stroke()
        c.select_font_face('NanumSquare', cairo.FONT_SLANT_NORMAL, cairo.FONT_WEIGHT_BOLD); c.set_font_size(s * .3)
        e = c.text_extents('PDF'); c.move_to(cx - e[2] / 2 - e[0], cy + s * .22); c.show_text('PDF')
    elif kind == 'foal':      # 꼬리표(라벨)
        c.move_to(cx - s * .55, cy - s * .32); c.line_to(cx + s * .25, cy - s * .32); c.line_to(cx + s * .6, cy)
        c.line_to(cx + s * .25, cy + s * .32); c.line_to(cx - s * .55, cy + s * .32); c.close_path(); c.stroke()
        c.arc(cx + s * .22, cy, s * .07, 0, 2 * math.pi); c.stroke()
        c.move_to(cx - s * .38, cy - s * .06); c.line_to(cx - s * .02, cy - s * .06); c.stroke()
        c.move_to(cx - s * .38, cy + s * .1); c.line_to(cx - s * .12, cy + s * .1); c.stroke()

def surface_from(img):
    a = np.asarray(img.convert('RGBA')).copy()
    bgra = bytearray(np.ascontiguousarray(a[..., [2, 1, 0, 3]]).tobytes())
    s = cairo.ImageSurface.create_for_data(bgra, cairo.FORMAT_ARGB32, a.shape[1], a.shape[0], a.shape[1] * 4)
    s._shape = a.shape
    return s, (bgra, a.shape)

def to_img(b):
    buf, shp = b
    arr = np.frombuffer(bytes(buf), dtype=np.uint8).reshape(shp)
    return Image.fromarray(arr[..., [2, 1, 0, 3]].copy(), 'RGBA').convert('RGB')

def rrect(c, x, y, w, h, r):
    c.new_sub_path(); c.arc(x + w - r, y + r, r, -math.pi / 2, 0); c.arc(x + w - r, y + h - r, r, 0, math.pi / 2)
    c.arc(x + r, y + h - r, r, math.pi / 2, math.pi); c.arc(x + r, y + r, r, math.pi, 1.5 * math.pi); c.close_path()

def toggle(c, right, cy, sel, acc):
    # 「모양 [귀여운 | 차분한]」 단추
    c.select_font_face('NanumGothic', cairo.FONT_SLANT_NORMAL, cairo.FONT_WEIGHT_BOLD)
    c.set_font_size(12)
    segw, h = 54, 24
    x = right - segw * 2
    rrect(c, x, cy - h / 2, segw * 2, h, h / 2); c.set_source_rgb(0.93, 0.94, 0.95); c.fill_preserve()
    c.set_source_rgb(0.84, 0.86, 0.89); c.set_line_width(1); c.stroke()
    sx = x + (0 if sel == 0 else segw)
    rrect(c, sx + 2, cy - h / 2 + 2, segw - 4, h - 4, (h - 4) / 2); c.set_source_rgb(*[v / 255 for v in acc]); c.fill()
    for i, t in enumerate(['귀여운', '차분한']):
        e = c.text_extents(t)
        c.move_to(x + segw * i + segw / 2 - e[2] / 2 - e[0], cy + 4.3)
        c.set_source_rgb(1, 1, 1) if i == sel else c.set_source_rgb(0.42, 0.45, 0.5)
        c.show_text(t)
    c.set_font_size(12); c.select_font_face('NanumGothic', cairo.FONT_SLANT_NORMAL, cairo.FONT_WEIGHT_NORMAL)
    e = c.text_extents('모양'); c.move_to(x - 8 - e[2] - e[0], cy + 4.3); c.set_source_rgb(0.42, 0.45, 0.5); c.show_text('모양')

def badge_box(a):
    sub = a[:110, :130].astype(float) / 255
    mx = sub.max(-1); mn = sub.min(-1); sat = np.where(mx > 0, (mx - mn) / np.maximum(mx, 1e-6), 0)
    m = sat > 0.06
    lab, n = ndimage.label(m)
    best = None
    for i, sl in enumerate(ndimage.find_objects(lab)):
        h = sl[0].stop - sl[0].start; w = sl[1].stop - sl[1].start
        if h > 30 and w > 30 and (best is None or w * h > best[2] * best[3]): best = (sl[1].start, sl[0].start, w, h)
    return best

DROP = {'rabbit': (555, 278, 106, 106), 'cat': (540, 323, 114, 115), 'sheep': (645, 364, 105, 105)}
PILL = {'rabbit': (1062, 50), 'dog': (929, 35), 'cat': (1139, 35), 'sheep': (1059, 35), 'foal': (1059, 35)}

for k in ['rabbit', 'dog', 'cat', 'sheep', 'foal']:
    orig = Image.open(SRC + k + '_t.png').convert('RGB')
    a = np.asarray(orig)
    bb = {'rabbit': (33, 22, 58, 58)}.get(k, (15, 10, 48, 48))
    # --- 귀여운 모양 (지금 + 전환 단추 자리)
    s, buf = surface_from(orig); c = cairo.Context(s)
    toggle(c, PILL[k][0] - 14, PILL[k][1], 0, ACCENT[k]); s.flush()
    to_img(buf).save(OUT + k + '_cute.png')
    # --- 차분한 모양
    cal = Image.fromarray(recolor(a))
    s, buf = surface_from(cal); c = cairo.Context(s)
    # 위쪽 머리띠 그림 → 남색 네모 아이콘
    x, y, w, h = bb
    pad = 3
    bgc = [v / 255 for v in np.asarray(cal)[y + h // 2, x + w + 6]]
    c.rectangle(x - pad, y - pad, w + pad * 2, h + pad * 2); c.set_source_rgb(*bgc); c.fill()
    side = min(w, h) - 4
    rrect(c, x + (w - side) / 2, y + (h - side) / 2, side, side, side * .22); c.set_source_rgb(*[v / 255 for v in SLATE]); c.fill()
    glyph(c, k, x + w / 2, y + h / 2, side * .46, (255, 255, 255), max(2, side / 16))
    # 가운데 큰 그림 → 연한 회색 동그라미 + 선 아이콘
    if k in DROP:
        x, y, w, h = DROP[k]
        bgc = [v / 255 for v in np.asarray(cal)[y + h // 2, x - 12]]
        c.rectangle(x - 4, y - 4, w + 8, h + 8); c.set_source_rgb(*bgc); c.fill()
        c.arc(x + w / 2, y + h / 2, w / 2, 0, 2 * math.pi); c.set_source_rgb(0.92, 0.93, 0.95); c.fill()
        glyph(c, k, x + w / 2, y + h / 2, w * .36, (107, 122, 143), 3.2)
    toggle(c, PILL[k][0] - 14, PILL[k][1], 1, SLATE); s.flush()
    to_img(buf).save(OUT + k + '_calm.png')
    print(k, bb)

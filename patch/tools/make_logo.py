#!/usr/bin/env python3
"""Original SF2 TOOLS logo: a ring (the "O" of TOOLS) sliced by one diagonal slash, lime tile + ink.
Writes the in-app vector (patch/res/drawable/sf_emblem.xml), the launcher PNGs and the adaptive foreground."""
import math, pathlib
from PIL import Image, ImageDraw

HERE = pathlib.Path(__file__).resolve().parent.parent
LIME, INK = (0xDF, 0xFD, 0x3B), (0x0A, 0x0A, 0x0A)
VB = 108.0
C = (54.0, 54.0)
R, r = 32.0, 18.0          # ring outer / inner radius
ANG = math.radians(-38)    # slash direction
G, S = 2.4, 4.6            # perpendicular gap, slide along the slash
DOT = 3.6                  # centre dot
TILE_R = 25.0

u = (math.cos(ANG), math.sin(ANG))
n = (-u[1], u[0])


def halves():
    out = []
    for sign in (1, -1):
        off = (sign * (G * n[0] + S * u[0]), sign * (G * n[1] + S * u[1]))
        a0 = (C[0] - sign * R * u[0] + off[0], C[1] - sign * R * u[1] + off[1])   # outer start
        a1 = (C[0] + sign * R * u[0] + off[0], C[1] + sign * R * u[1] + off[1])   # outer end
        b1 = (C[0] + sign * r * u[0] + off[0], C[1] + sign * r * u[1] + off[1])
        b0 = (C[0] - sign * r * u[0] + off[0], C[1] - sign * r * u[1] + off[1])
        out.append((a0, a1, b1, b0))
    return out


def f(x):
    return f"{x:.2f}".rstrip("0").rstrip(".")


def path_data(scale=1.0, dx=0.0, dy=0.0):
    def P(p):
        return f"{f((p[0]-54)*scale+54+dx)},{f((p[1]-54)*scale+54+dy)}"
    d = ""
    for a0, a1, b1, b0 in halves():
        d += f"M{P(a0)}A{f(R*scale)},{f(R*scale)} 0 0 1 {P(a1)}L{P(b1)}A{f(r*scale)},{f(r*scale)} 0 0 0 {P(b0)}Z"
    # centre dot
    cx, cy, rr = 54 + dx, 54 + dy, DOT * scale
    d += f"M{f(cx-rr)},{f(cy)}a{f(rr)},{f(rr)} 0 1 0 {f(2*rr)},0a{f(rr)},{f(rr)} 0 1 0 {f(-2*rr)},0Z"
    return d


def vector_xml():
    hexc = lambda c: "#%02X%02X%02X" % c
    tile = (f"M{f(TILE_R)},0H{f(VB-TILE_R)}A{f(TILE_R)},{f(TILE_R)} 0 0 1 {f(VB)},{f(TILE_R)}V{f(VB-TILE_R)}"
            f"A{f(TILE_R)},{f(TILE_R)} 0 0 1 {f(VB-TILE_R)},{f(VB)}H{f(TILE_R)}A{f(TILE_R)},{f(TILE_R)} 0 0 1 0,{f(VB-TILE_R)}"
            f"V{f(TILE_R)}A{f(TILE_R)},{f(TILE_R)} 0 0 1 {f(TILE_R)},0Z")
    return ('<?xml version="1.0" encoding="utf-8"?>\n'
            '<vector xmlns:android="http://schemas.android.com/apk/res/android"\n'
            '    android:width="108dp" android:height="108dp" android:viewportWidth="108" android:viewportHeight="108">\n'
            f'    <path android:fillColor="{hexc(LIME)}" android:pathData="{tile}"/>\n'
            f'    <path android:fillColor="{hexc(INK)}" android:pathData="{path_data()}"/>\n'
            '</vector>\n')


def poly_arc(cx, cy, rad, a_from, a_to, steps=96):
    return [(cx + rad * math.cos(a_from + (a_to - a_from) * i / steps),
             cy + rad * math.sin(a_from + (a_to - a_from) * i / steps)) for i in range(steps + 1)]


def render(size, tile=True, scale=1.0, ss=4):
    k = size * ss / VB
    im = Image.new("RGBA", (size * ss, size * ss), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    if tile:
        d.rounded_rectangle((0, 0, size * ss - 1, size * ss - 1), radius=TILE_R * k, fill=LIME + (255,))
    for sign, (a0, a1, b1, b0) in zip((1, -1), halves()):
        off = (sign * (G * n[0] + S * u[0]), sign * (G * n[1] + S * u[1]))
        base = ANG if sign == 1 else ANG + math.pi
        # half starts at angle(-u) going clockwise through n -> for sign=1: from ANG+pi to ANG+2pi
        a_from = ANG + math.pi if sign == 1 else ANG
        pts = poly_arc(C[0] + off[0], C[1] + off[1], R, a_from, a_from + math.pi)
        pts += poly_arc(C[0] + off[0], C[1] + off[1], r, a_from + math.pi, a_from, )
        pts = [((54 + (x - 54) * scale) * k, (54 + (y - 54) * scale) * k) for x, y in pts]
        d.polygon(pts, fill=INK + (255,))
    cx, cy, rr = 54 * k, 54 * k, DOT * scale * k
    d.ellipse((cx - rr, cy - rr, cx + rr, cy + rr), fill=INK + (255,))
    return im.resize((size, size), Image.LANCZOS)


if __name__ == "__main__":
    (HERE / "res/drawable").mkdir(parents=True, exist_ok=True)
    (HERE / "res/drawable/sf_emblem.xml").write_text(vector_xml(), encoding="utf-8")
    for name, px in {"mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192}.items():
        render(px, tile=True).save(HERE / f"res/icons/ic_launcher_{name}.png")
    # adaptive foreground (108dp = 432px, safe zone = central 66%): ring only, ink on transparent
    render(432, tile=False, scale=0.82).save(HERE / "res/icons/ic_launcher_foreground.png")
    prev = Image.new("RGBA", (860, 300), (24, 24, 24, 255))
    big = render(220, tile=True)
    prev.alpha_composite(big, (30, 40))
    for i, px in enumerate((96, 64, 48)):
        prev.alpha_composite(render(px, tile=True), (290 + i * 120, 100))
    light = Image.new("RGBA", (260, 300), (237, 237, 237, 255))
    light.alpha_composite(render(120, tile=True), (70, 90))
    prev.alpha_composite(light, (600, 0))
    prev.convert("RGB").save(HERE.parent / "design/icon_preview.png")

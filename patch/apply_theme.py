#!/usr/bin/env python3
"""
SF2 Bundle Workshop - "Crimson Dojo" UI theme + minimal layout patch.

Applies a visual-only reskin to an apktool-decoded copy of the APK
(the decoded folder is passed as the first argument).

What it changes
  * colour palette (dark + light), pill buttons, larger card radii
  * minimal layout: compact header, floating bottom navbar (Open / Create / Help),
    hatched divider, emblem on splash
  * coral tint for progress bars, seek bars and check boxes
  * launcher icon

What it never touches: file parsing, bundle building, import/export,
audio, XML decoding, the Credits screen or any click handler.
Every replacement must match exactly once, otherwise the script aborts.
"""
import pathlib
import re
import shutil
import sys

HERE = pathlib.Path(__file__).resolve().parent
OUT = pathlib.Path(sys.argv[1]).resolve()
SMALI = OUT / "smali"
MAIN = SMALI / "com/skyport/bundleworkshop/MainActivity.smali"
PKG = "Lcom/skyport/bundleworkshop/MainActivity;"


def c(argb: int) -> str:
    """ARGB -> smali signed hex literal."""
    s = argb - (1 << 32) if argb >= 0x80000000 else argb
    return f"-0x{-s:x}" if s < 0 else f"0x{s:x}"


# ------------------------------------------------------------------ palette
# Reference: soft blue-grey light panel, charcoal dark panel, coral accent,
# mint chips.  Names follow the app's own fields (u0..B0).
DARK = dict(bg=0xFF242424, card=0xFF2F2F2F, surface=0xFF3A3A3A, stroke=0xFF4B4B4B,
            text=0xFFF2F2F2, muted=0xFFA3A3AA)
LIGHT = dict(bg=0xFFD9DEE8, card=0xFFE8EBF2, surface=0xFFF4F6FA, stroke=0xFFB4BCCD,
             text=0xFF1A1A1A, muted=0xFF596072)
CORAL = 0xFFF26B78
CORAL_PRESSED = 0xFFD4525F
ON_CORAL = 0xFF1C1C1C
MINT = 0xFF8FE3D0
SPLASH_BG = 0xFF1B1B1B


def read(p):
    return p.read_text(encoding="utf-8")


def write(p, s):
    p.write_text(s, encoding="utf-8")


def sub_once(text, old, new, what):
    n = text.count(old)
    if n != 1:
        sys.exit(f"[abort] {what}: expected 1 match, found {n}")
    return text.replace(old, new)


def method_span(text, header):
    start = text.find(header)
    if start < 0 or text.count(header) != 1:
        sys.exit(f"[abort] method not found exactly once: {header}")
    end = text.index("\n.end method", start)
    return start, end


def patch_in_method(text, header, old, new, what):
    s, e = method_span(text, header)
    body = text[s:e]
    body = sub_once(body, old, new, what)
    return text[:s] + body + text[e:]


# ---------------------------------------------------------------- MainActivity
src = read(MAIN)

# 1) palette (onCreate)
oc = ".method public final onCreate(Landroid/os/Bundle;)V"
pairs = [
    ("-0xeeece7", c(DARK["bg"])), ("-0x90807", c(LIGHT["bg"])),
    ("-0xe8e5df", c(DARK["card"])),
    ("-0xddd9cf", c(DARK["surface"])), ("-0x120f0d", c(LIGHT["surface"])),
    ("-0xc8c2b8", c(DARK["stroke"])), ("-0x2c2721", c(LIGHT["stroke"])),
    ("-0x151311", c(DARK["text"])), ("-0xe2ddd5", c(LIGHT["text"])),
    ("-0x62584b", c(DARK["muted"])), ("-0x9b9387", c(LIGHT["muted"])),
    ("-0xc2ac81", c(CORAL)), ("-0xd1bfa1", c(CORAL)),
]
for old, new in pairs:
    src = patch_in_method(src, oc, f"const v{'2' if old in ('-0xeeece7','-0x90807') else '5' if old not in ('-0xc2ac81','-0xd1bfa1') else '1'}, {old}",
                          f"const v{'2' if old in ('-0xeeece7','-0x90807') else '5' if old not in ('-0xc2ac81','-0xd1bfa1') else '1'}, {new}",
                          f"palette {old}")
# light-mode card colour is "move v5, v2" (v2 == -1 == white)
src = patch_in_method(src, oc, ":cond_7\n    move v5, v2", f":cond_7\n    const v5, {c(LIGHT['card'])}", "light card")
# colour used for text on accent surfaces
src = patch_in_method(src, oc, f"    iput v2, p0, {PKG}->B0:I",
                      f"    const v2, {c(ON_CORAL)}\n\n    iput v2, p0, {PKG}->B0:I", "B0 on-accent")

# 2) rounder shapes: p0() corner radius x2
src = patch_in_method(
    src, ".method public final p0(III)Landroid/graphics/drawable/GradientDrawable;",
    "    move-result p1\n\n    int-to-float p1, p1",
    "    move-result p1\n\n    mul-int/lit8 p1, p1, 0x2\n\n    int-to-float p1, p1", "p0 radius")

# 3) pill buttons + coral pressed state
t0 = ".method public final t0(Landroid/widget/Button;Z)V"
src = patch_in_method(src, t0, "const/16 v5, 0x8", "const/16 v5, 0x18", "t0 pill radius")
src = patch_in_method(src, t0, "const v3, -0x98784f", f"const v3, {c(CORAL_PRESSED)}", "t0 pressed")

# 4) roomier button label padding
src = patch_in_method(src, ".method public final e(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;",
                      "const/16 p1, 0x9", "const/16 p1, 0xe", "button padding")

# 5) header: emblem in title row, chip row + energy bar below it
src = sub_once(
    src,
    '    move-result-object v0\n\n    const-string v2, "SF2 / Bundle Workshop"\n',
    f'    move-result-object v0\n\n    invoke-virtual {{v6, v0}}, {PKG}->sfEmblem(Landroid/widget/LinearLayout;)V\n\n'
    '    const-string v2, "SF2 / Bundle Workshop"\n', "title emblem")
# 5b) minimal layout: help button leaves the title row (it becomes a bottom-nav tab)
src = sub_once(
    src,
    "    const/16 v13, 0x2a\n\n    invoke-virtual {v6, v0, v2, v13}, " + PKG + "->E(Landroid/widget/LinearLayout;Landroid/view/View;I)V\n",
    "    const/16 v13, 0x2a\n", "title help button")

# 5c) the Open / Create mode row is no longer added to the page; it becomes the bottom navbar
src = sub_once(
    src,
    "    invoke-virtual {v6, v0, v3}, " + PKG + "->D0(Landroid/widget/LinearLayout;Landroid/view/View;)V\n\n"
    "    iget-object v2, v6, " + PKG + "->E:Landroid/widget/LinearLayout;\n\n"
    "    invoke-virtual {v6, v2, v0}, " + PKG + "->a(Landroid/widget/LinearLayout;Landroid/view/View;)V\n",
    "    invoke-virtual {v6, v0, v3}, " + PKG + "->D0(Landroid/widget/LinearLayout;Landroid/view/View;)V\n\n"
    "    invoke-virtual {v6, v0}, " + PKG + "->sfNavRow(Landroid/widget/LinearLayout;)V\n", "mode row -> navbar")

# 5d) airier page padding
src = sub_once(
    src,
    "    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/view/View;->setPadding(IIII)V\n\n"
    "    iget-object v0, v6, " + PKG + "->E:Landroid/widget/LinearLayout;\n",
    "    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/view/View;->setPadding(IIII)V\n\n"
    "    invoke-virtual {v6, v0}, " + PKG + "->sfPad(Landroid/view/View;)V\n\n"
    "    iget-object v0, v6, " + PKG + "->E:Landroid/widget/LinearLayout;\n", "page padding")

# 5e) a few more dp between rows
src = patch_in_method(src, ".method public final a(Landroid/widget/LinearLayout;Landroid/view/View;)V",
                      "const/4 v1, 0x6", "const/16 v1, 0x8", "row spacing")

# 5f) every page of f() goes through the navbar shell
s0_, e0_ = method_span(src, ".method public final f()V")
body = src[s0_:e0_]
old_sc = "    invoke-virtual {v6, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V\n"
if body.count(old_sc) != 2:
    sys.exit(f"[abort] expected 2 setContentView in f(), found {body.count(old_sc)}")
body = body.replace(old_sc, "    invoke-virtual {v6, v0}, " + PKG + "->sfSetContent(Landroid/view/View;)V\n")
src = src[:s0_] + body + src[e0_:]

# 5g) new field that carries the nav row from f() to the shell
src = sub_once(src, ".field public E:Landroid/widget/LinearLayout;\n",
               ".field public E:Landroid/widget/LinearLayout;\n\n.field public sfNav:Landroid/widget/LinearLayout;\n", "field sfNav")

# 6) progress / seek / check box tint
src = sub_once(
    src,
    "    iput-object v0, v6, " + PKG + "->G:Landroid/widget/ProgressBar;\n",
    "    iput-object v0, v6, " + PKG + "->G:Landroid/widget/ProgressBar;\n\n"
    f"    invoke-virtual {{v6, v0}}, {PKG}->sfProgress(Landroid/widget/ProgressBar;)V\n", "progress tint")
src = sub_once(
    src,
    "    invoke-direct {v5, v8}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V\n",
    "    invoke-direct {v5, v8}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V\n\n"
    f"    invoke-virtual {{v8, v5}}, {PKG}->sfSeek(Landroid/widget/SeekBar;)V\n", "seek tint")
cb_re = re.compile(r"(    invoke-direct \{(v\d+), (p0|v\d+)\}, Landroid/widget/CheckBox;-><init>\(Landroid/content/Context;\)V\n)")
src, n_cb = cb_re.subn(lambda m: m.group(1) + f"\n    invoke-virtual {{{m.group(3)}, {m.group(2)}}}, {PKG}->sfCheck(Landroid/widget/CheckBox;)V\n", src)
if n_cb != 3:
    sys.exit(f"[abort] expected 3 CheckBox sites, found {n_cb}")

# 7) splash: new background + big emblem above TEAM_SKYPORT (credit text untouched)
src = sub_once(
    src,
    "    const v1, -0xefece7\n\n    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundColor(I)V\n",
    f"    const v1, {c(SPLASH_BG)}\n\n    invoke-virtual {{p1, v1}}, Landroid/view/View;->setBackgroundColor(I)V\n\n"
    f"    invoke-virtual {{p0, p1}}, {PKG}->sfSplash(Landroid/widget/LinearLayout;)V\n", "splash")

# 8) new helper methods
helpers = read(HERE / "helpers.smali")
for k, v in dict(MINT=MINT, ON_CORAL=ON_CORAL).items():
    helpers = helpers.replace("{" + k + "}", c(v))
src = src.rstrip("\n") + "\n\n" + helpers.strip("\n") + "\n"
write(MAIN, src)

# ---------------------------------------------------------- other smali files
u = SMALI / "a/u.smali"  # model / image preview canvas
t = read(u)
t = sub_once(t, "const v0, -0xefece7", f"const v0, {c(DARK['bg'])}", "preview bg dark")
t = sub_once(t, "const v0, -0x1e1a15", f"const v0, {c(LIGHT['bg'])}", "preview bg light")
write(u, t)

y = SMALI / "a/y.smali"  # thumbnail placeholder background
t = read(y)
t = sub_once(t, "const v3, -0xddd8cf", f"const v3, {c(DARK['surface'])}", "thumb dark")
t = sub_once(t, "const v3, -0x120f0d", f"const v3, {c(LIGHT['surface'])}", "thumb light")
write(y, t)

# ------------------------------------------------------------------ resources
res = OUT / "res"
for sub in ("drawable", "drawable-nodpi"):
    (res / sub).mkdir(parents=True, exist_ok=True)
    for f in (HERE / "res" / sub).iterdir():
        shutil.copy(f, res / sub / f.name)
for dens in ("mdpi", "hdpi", "xhdpi", "xxhdpi", "xxxhdpi"):
    shutil.copy(HERE / "res/icons" / f"ic_launcher_{dens}.png", res / f"mipmap-{dens}" / "ic_launcher.png")

pub = res / "values/public.xml"
t = read(pub)
add = ('    <public type="drawable" name="sf_emblem" id="0x7f010003" />\n'
       '    <public type="drawable" name="sf_energy_bar" id="0x7f010004" />\n'
       '    <public type="drawable" name="sf_hatch_tile" id="0x7f010005" />\n')
t = sub_once(t, "</resources>", add + "</resources>", "public.xml")
write(pub, t)

print("theme applied OK")

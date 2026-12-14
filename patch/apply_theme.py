#!/usr/bin/env python3
"""
SF2 TOOLS (ex SF2 Bundle Workshop) - "Lime Glass" UI patch.

Run on an apktool-decoded copy of the APK (the decoded folder is the first argument).
Visual layer only: new Home / Settings / About pages, glass navbar, lime-black-white palette.
The original Open / Create work screens and every tool action are untouched; they are reached
from the new Home page.

The new UI lives in patch/java (compiled to patch/smali by make_smali.sh); this script only
adds small hooks into the original smali. Each replacement must match exactly once or it aborts.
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
UI = "Lcom/skyport/bundleworkshop/SfUi;"


def c(argb: int) -> str:
    s = argb - (1 << 32) if argb >= 0x80000000 else argb
    return f"-0x{-s:x}" if s < 0 else f"0x{s:x}"


# colours that live in separate original classes (preview canvas, thumbnail placeholder)
DARK_BG, LIGHT_BG = 0xFF0A0A0A, 0xFFEDEDED
DARK_SURFACE, LIGHT_SURFACE = 0xFF222222, 0xFFF4F4F4
LIME_PRESSED = 0xFFB9D81C
SPLASH_BG = 0xFF0A0A0A

ICON_NAMES = ["sf_emblem", "ic_home", "ic_tune", "ic_info", "ic_folder", "ic_add",
              "ic_arrow", "ic_book", "ic_refresh", "ic_people", "ic_chevron", "ic_back"]
FIRST_ID = 0x7F010003  # must match SfUi.IC_* constants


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
    if text.count(header) != 1:
        sys.exit(f"[abort] method not found exactly once: {header}")
    start = text.find(header)
    return start, text.index("\n.end method", start)


def patch_in_method(text, header, old, new, what):
    s, e = method_span(text, header)
    return text[:s] + sub_once(text[s:e], old, new, what) + text[e:]


src = read(MAIN)

# 1) palette + theme preference: runs right after the original palette in onCreate
src = patch_in_method(
    src, ".method public final onCreate(Landroid/os/Bundle;)V",
    f"    iput v2, p0, {PKG}->B0:I\n",
    f"    iput v2, p0, {PKG}->B0:I\n\n    invoke-static {{p0}}, {UI}->palette({PKG})V\n", "palette hook")

# 2) rounder shapes (p0 radius x2) and pill buttons with lime pressed state
src = patch_in_method(
    src, ".method public final p0(III)Landroid/graphics/drawable/GradientDrawable;",
    "    move-result p1\n\n    int-to-float p1, p1",
    "    move-result p1\n\n    mul-int/lit8 p1, p1, 0x2\n\n    int-to-float p1, p1", "p0 radius")
t0 = ".method public final t0(Landroid/widget/Button;Z)V"
src = patch_in_method(src, t0, "const/16 v5, 0x8", "const/16 v5, 0x18", "t0 pill radius")
src = patch_in_method(src, t0, "const v3, -0x98784f", f"const v3, {c(LIME_PRESSED)}", "t0 pressed")
src = patch_in_method(src, ".method public final e(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;",
                      "const/16 p1, 0x9", "const/16 p1, 0xe", "button padding")
src = patch_in_method(src, ".method public final a(Landroid/widget/LinearLayout;Landroid/view/View;)V",
                      "const/4 v1, 0x6", "const/16 v1, 0x8", "row spacing")

# 3) work-screen header: back button + mode title; mode row / help / language move to the new pages
src = sub_once(
    src, '    const-string v2, "SF2 / Bundle Workshop"\n',
    f"    invoke-static {{v6}}, {UI}->workTitle({PKG})Ljava/lang/String;\n\n    move-result-object v2\n",
    "work title")
src = sub_once(
    src, f"    invoke-virtual {{v6, v0, v2, v12}}, {PKG}->E(Landroid/widget/LinearLayout;Landroid/view/View;I)V\n",
    f"    invoke-static {{v6, v0}}, {UI}->workHeader({PKG}Landroid/widget/LinearLayout;)V\n", "language -> back button")
src = sub_once(
    src, f"    invoke-virtual {{v6, v0, v2, v13}}, {PKG}->E(Landroid/widget/LinearLayout;Landroid/view/View;I)V\n",
    "", "help button leaves header")
src = sub_once(
    src,
    f"    invoke-virtual {{v6, v0, v3}}, {PKG}->D0(Landroid/widget/LinearLayout;Landroid/view/View;)V\n\n"
    f"    iget-object v2, v6, {PKG}->E:Landroid/widget/LinearLayout;\n\n"
    f"    invoke-virtual {{v6, v2, v0}}, {PKG}->a(Landroid/widget/LinearLayout;Landroid/view/View;)V\n",
    f"    invoke-virtual {{v6, v0, v3}}, {PKG}->D0(Landroid/widget/LinearLayout;Landroid/view/View;)V\n",
    "mode row leaves page")

# 4) page padding + every f() page goes through the new shell
src = sub_once(
    src,
    "    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/view/View;->setPadding(IIII)V\n\n"
    f"    iget-object v0, v6, {PKG}->E:Landroid/widget/LinearLayout;\n",
    "    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/view/View;->setPadding(IIII)V\n\n"
    f"    invoke-static {{v6, v0}}, {UI}->pad({PKG}Landroid/view/View;)V\n\n"
    f"    iget-object v0, v6, {PKG}->E:Landroid/widget/LinearLayout;\n", "page padding")
s0_, e0_ = method_span(src, ".method public final f()V")
body = src[s0_:e0_]
old_sc = "    invoke-virtual {v6, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V\n"
if body.count(old_sc) != 2:
    sys.exit(f"[abort] expected 2 setContentView in f(), found {body.count(old_sc)}")
body = body.replace(old_sc, f"    invoke-static {{v6, v0}}, {UI}->setContent({PKG}Landroid/view/View;)V\n")
src = src[:s0_] + body + src[e0_:]

# 5) accent tint for progress / seek / check boxes
src = sub_once(
    src, f"    iput-object v0, v6, {PKG}->G:Landroid/widget/ProgressBar;\n",
    f"    iput-object v0, v6, {PKG}->G:Landroid/widget/ProgressBar;\n\n"
    f"    invoke-static {{v6, v0}}, {UI}->progress({PKG}Landroid/widget/ProgressBar;)V\n", "progress tint")
src = sub_once(
    src, "    invoke-direct {v5, v8}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V\n",
    "    invoke-direct {v5, v8}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V\n\n"
    f"    invoke-static {{v8, v5}}, {UI}->seek({PKG}Landroid/widget/SeekBar;)V\n", "seek tint")
cb_re = re.compile(r"(    invoke-direct \{(v\d+), (p0|v\d+)\}, Landroid/widget/CheckBox;-><init>\(Landroid/content/Context;\)V\n)")
src, n_cb = cb_re.subn(
    lambda m: m.group(1) + f"\n    invoke-static {{{m.group(3)}, {m.group(2)}}}, {UI}->check({PKG}Landroid/widget/CheckBox;)V\n", src)
if n_cb != 3:
    sys.exit(f"[abort] expected 3 CheckBox sites, found {n_cb}")

# 6) splash: SfUi.splash hides the credit-text view and shows the full-screen SfSplash; the original 2 s timer
#    (lengthened to 2.4 s for the new animation) then builds Home (SfUi.setContent -> showBars) and the 'free application' notice that follows is kept
src = sub_once(
    src, "    const v1, -0xefece7\n\n    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundColor(I)V\n",
    f"    const v1, {c(SPLASH_BG)}\n\n    invoke-virtual {{p1, v1}}, Landroid/view/View;->setBackgroundColor(I)V\n\n"
    f"    invoke-static {{p0, p1}}, {UI}->splash({PKG}Landroid/widget/LinearLayout;)V\n", "splash")

# 7) back key: work screen / Settings / About return to Home first
src = patch_in_method(
    src, ".method public final onBackPressed()V",
    f"    iget-boolean v0, p0, {PKG}->k:Z\n",
    f"    invoke-static {{p0}}, {UI}->onBack({PKG})Z\n\n    move-result v0\n\n    if-eqz v0, :sf_back\n\n    return-void\n\n"
    f"    :sf_back\n    iget-boolean v0, p0, {PKG}->k:Z\n", "back key")

src = sub_once(src, "    const-wide/16 v1, 0x7d0\n", "    const-wide/16 v1, 0x960\n", "splash length 2.4 s")

# 8) languages: slot 0 = English, 1 = Russian, 2 = Indonesian (was Kazakh)
src = patch_in_method(
    src, ".method public final w0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
    "    move-object p1, p3\n",
    f"    invoke-static {{p0, p1}}, Lcom/skyport/bundleworkshop/SfI18n;->tr({PKG}Ljava/lang/String;)Ljava/lang/String;\n\n"
    "    move-result-object p1\n", "w0 -> Indonesian")
src = sub_once(src, '    const-string v0, "kz"\n', '    const-string v0, "id"\n', "guide code kz -> id")

# 9) new app name in the few user-visible hard-coded places
src = sub_once(src, '"SF2 / Bundle Workshop \\u2014 Credits"', '"SF2 TOOLS \\u2014 Credits"', "credits title")
write(MAIN, src)
for rel, expected in (("com/skyport/bundleworkshop/BundleJobService.smali", 2), ("a/M.smali", 4), ("a/w.smali", 3)):
    f = SMALI / rel
    s = read(f)
    if s.count("SF2 Bundle Workshop") != expected:
        sys.exit(f"[abort] app name in {rel}: expected {expected}, found {s.count('SF2 Bundle Workshop')}")
    write(f, s.replace("SF2 Bundle Workshop", "SF2 TOOLS"))
VERSION = "vrsxy-1.0"
f = SMALI / "a/X0.smali"
write(f, sub_once(read(f), '"Bundle Workshop 0.16.13 RC / "', f'"SF2 TOOLS {VERSION} / "', "report header"))
f = SMALI / "a/M.smali"
write(f, sub_once(read(f), "SF2 TOOLS \\u00b7 0.16.13 RC", f"SF2 TOOLS \\u00b7 {VERSION}", "credits version line"))
yml = OUT / "apktool.yml"
write(yml, sub_once(read(yml), "versionName: 0.16.13-rc", f"versionName: {VERSION}", "versionName"))

# 9b) professional wording: rewrite the English (and where listed, Russian) literals of w0(en, ru, third) calls
import json, re
STR = json.loads((HERE / "strings_pro.json").read_text(encoding="utf-8"))


def smali_dec(s):
    return re.sub(r'\\(u[0-9a-fA-F]{4}|.)', lambda m: chr(int(m.group(1)[1:], 16)) if m.group(1)[0] == "u" and len(m.group(1)) == 5
                  else {"n": "\n", "t": "\t", "r": "\r"}.get(m.group(1), m.group(1)), s)


def smali_enc(s):
    out = []
    for ch in s:
        if ch == "\\": out.append("\\\\")
        elif ch == '"': out.append('\\"')
        elif ch == "\n": out.append("\\n")
        elif ch == "\t": out.append("\\t")
        elif ord(ch) > 126: out.append("\\u%04x" % ord(ch))
        else: out.append(ch)
    return "".join(out)


STRMAP = {e["old_en"]: e for e in STR}
CONST = re.compile(r'^(\s*const-string [vp]\d+, ")((?:[^"\\]|\\.)*)(")\s*$')
hits = {}
for sf in SMALI.rglob("*.smali"):
    lines = read(sf).split("\n")
    changed = False
    for i, line in enumerate(lines):
        m = CONST.match(line)
        if not m:
            continue
        e = STRMAP.get(smali_dec(m.group(2)))
        if not e:
            continue
        lo, hi = max(0, i - 10), min(len(lines), i + 14)
        if not any("->w0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)" in x for x in lines[i:hi]):
            continue
        # the Russian literal of the same call sits within a few lines (the order of the three constants varies)
        for j in range(lo, hi):
            mj = CONST.match(lines[j])
            if j != i and mj and smali_dec(mj.group(2)) == e["old_ru"]:
                lines[j] = mj.group(1) + smali_enc(e["new_ru"]) + mj.group(3)
                break
        lines[i] = m.group(1) + smali_enc(e["new_en"]) + m.group(3)
        hits[e["old_en"]] = hits.get(e["old_en"], 0) + 1
        changed = True
    if changed:
        write(sf, "\n".join(lines))
missing = [k for k in STRMAP if k not in hits]
if missing:
    sys.exit(f"[abort] string(s) not found in smali: {missing}")

# 9c) frosted-glass AlertDialogs: Builder.show()/create() -> SfUi.show()/create()
B_SHOW = re.compile(r"invoke-virtual \{([vp]\d+)\}, Landroid/app/AlertDialog\$Builder;->(show|create)\(\)Landroid/app/AlertDialog;")
glass_sites = 0
for sf in SMALI.rglob("*.smali"):
    s0 = read(sf)
    s1, n = B_SHOW.subn(lambda m: f"invoke-static {{{m.group(1)}}}, Lcom/skyport/bundleworkshop/SfUi;->{m.group(2)}(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;", s0)
    if n:
        write(sf, s1)
        glass_sites += n
if glass_sites != 20:
    sys.exit(f"[abort] AlertDialog.Builder show/create sites: expected 20, found {glass_sites}")

# ---------------------------------------------------------- other smali files
u = SMALI / "a/u.smali"
t = read(u)
t = sub_once(t, "const v0, -0xefece7", f"const v0, {c(DARK_BG)}", "preview bg dark")
t = sub_once(t, "const v0, -0x1e1a15", f"const v0, {c(LIGHT_BG)}", "preview bg light")
write(u, t)
y = SMALI / "a/y.smali"
t = read(y)
t = sub_once(t, "const v3, -0xddd8cf", f"const v3, {c(DARK_SURFACE)}", "thumb dark")
t = sub_once(t, "const v3, -0x120f0d", f"const v3, {c(LIGHT_SURFACE)}", "thumb light")
write(y, t)

# new classes (generated from patch/java by make_smali.sh)
gen = HERE / "smali"
if not gen.is_dir():
    sys.exit("[abort] patch/smali missing: run make_smali.sh first")
for f in gen.rglob("*.smali"):
    dest = SMALI / f.relative_to(gen)
    dest.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy(f, dest)

# ------------------------------------------------------------------ resources
res = OUT / "res"
(res / "drawable").mkdir(parents=True, exist_ok=True)
for f in (HERE / "res/drawable").iterdir():
    shutil.copy(f, res / "drawable" / f.name)
shutil.copy(HERE / "res/values/sf_dialog.xml", res / "values" / "sf_dialog.xml")   # rounded dialogs (alertDialogTheme overlay)
for dens in ("mdpi", "hdpi", "xhdpi", "xxhdpi", "xxxhdpi"):
    shutil.copy(HERE / "res/icons" / f"ic_launcher_{dens}.png", res / f"mipmap-{dens}" / "ic_launcher.png")
# adaptive launcher icon (minSdk 26): foreground = the supplied rune image, background = lime
shutil.copy(HERE / "res/icons/ic_launcher_foreground.png", res / "mipmap-xxxhdpi" / "ic_launcher_foreground.png")
(res / "mipmap-anydpi-v26").mkdir(exist_ok=True)
write(res / "mipmap-anydpi-v26/ic_launcher.xml",
      '<?xml version="1.0" encoding="utf-8"?>\n<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
      '    <background android:drawable="@color/sf_icon_bg"/>\n'
      '    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>\n</adaptive-icon>\n')
write(res / "values/sf_colors.xml",
      '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n    <color name="sf_icon_bg">#ffdffd3b</color>\n</resources>\n')
# assets: Indonesian guide + string table (replaces the Kazakh guide)
assets = OUT / "assets"
(assets / "i18n").mkdir(parents=True, exist_ok=True)
shutil.copy(HERE / "assets/i18n/id.tsv", assets / "i18n/id.tsv")
shutil.copy(HERE / "assets/guide/id.txt", assets / "guide/id.txt")
(assets / "guide/kz.txt").unlink()
# app name
mf = OUT / "AndroidManifest.xml"
write(mf, sub_once(read(mf), 'android:label="SF2 Bundle Workshop"', 'android:label="SF2 TOOLS"', "app label"))
missing = [n for n in ICON_NAMES if not (res / "drawable" / f"{n}.xml").exists()]
if missing:
    sys.exit(f"[abort] missing drawables: {missing}")
pub = res / "values/public.xml"
add = "".join(f'    <public type="drawable" name="{n}" id="0x{FIRST_ID + i:08x}" />\n' for i, n in enumerate(ICON_NAMES))
write(pub, sub_once(read(pub), "</resources>", add + "</resources>", "public.xml"))

print("SF2 TOOLS patch applied OK")

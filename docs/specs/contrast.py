"""Checks words on every sky and every surface (WCAG 2). Run: python contrast.py"""
import re
t = open("tokens.tex").read()
D = r"definecolor\{(\w+)\}\{HTML\}\{(\w+)\}"
def lum(h):
    v = [int(h[i:i+2], 16) / 255 for i in (0, 2, 4)]
    v = [c / 12.92 if c <= .04045 else ((c + .055) / 1.055) ** 2.4 for c in v]
    return .2126 * v[0] + .7152 * v[1] + .0722 * v[2]
def cr(a, b):
    a, b = sorted((lum(a), lum(b)), reverse=True)
    return (a + .05) / (b + .05)
base = dict(re.findall(D, t.split("SIX SKIES")[0]))
print("%-8s" % "sky", *("%6s" % x for x in ("strong", "soft", "high", "floor", "chip", "tile", "gold", "paper")))
for part in t.split("\\expandafter\\def\\csname sky@")[1:]:
    c = {**base, **dict(re.findall(D, part.split("\\newcommand{\\sky}")[0]))}
    on = lambda x: min(cr(c[x], c["skyT"]), cr(c[x], c["skyM"]))
    row = (on("s050"), on("s200"), on("s400"), min(cr(c["s050"], c["skyF"]), cr(c["s050"], c["skyG"])),
           cr(c["j100"], c["j600"]), cr(c["h400"], c["j800"]), cr(c["n800"], c["h400"]), cr(c["n800"], c["c050"]))
    print("%-8s" % part.split("\\")[0], *("%6.1f" % x for x in row))

"""Draws the 3D terrace for the design book: writes screens/terrace.tex.

The same camera and the same places as golmez_flutter/lib/kit/terrace.dart: turn, tilt, divide by
distance. Change both together. Run: python terrace.py"""
from math import sin, cos, pi

FAR, LEGS = 150.0, 8.5


class Eye:
    def __init__(s, turn, tilt, cy=55, cx=28):
        s.t, s.k, s.cx, s.cy = turn, tilt, cx, cy

    def near(s, x, z): return z * cos(s.t) - x * sin(s.t)

    def size(s, x, h, z): return FAR / (FAR - s.near(x, z) * cos(s.k) - h * sin(s.k))

    def at(s, x, h, z):
        q = s.size(x, h, z)
        return (s.cx + (x * cos(s.t) + z * sin(s.t)) * q,
                -s.cy + (h * cos(s.k) - s.near(x, z) * sin(s.k)) * q)


def edge(k): return 80 * sin(k) * FAR / (FAR + 80 * cos(k))


def scene(name, turn, tilt, seats, cy=55, floor=31, back='', chai=3):
    e, out = Eye(turn, tilt, cy), []
    pt = lambda p: f'({p[0]:.2f},{p[1]:.2f})'
    path = lambda ps: ' -- '.join(map(pt, ps))
    ring = lambda r, h, x=0, z=0, n=60: path(
        [e.at(x + r * cos(2 * pi * i / n), h, z + r * sin(2 * pi * i / n)) for i in range(n)]) + ' -- cycle'
    fill = lambda c, p: out.append(f'\\fill[{c}] {p};')
    draw = lambda c, p: out.append(f'\\draw[{c}] {p};')
    fl = floor + edge(0.5) - edge(tilt)
    pan = (turn / (2 * pi) * 336) % 56
    out.append(f'\\TerrT{{-{fl:.2f}}}{{-{pan:.2f}}}{{{(42 - turn / (2 * pi) * 336 + 24) % 336 - 24:.2f}}}{back}')
    # floor: tiles and the rug
    for r in (40, 58): draw('skyR,opacity=0.35,line width=0.4pt', ring(r, -LEGS))
    for i in range(16):
        a = i * pi / 8
        draw('skyR,opacity=0.3,line width=0.4pt',
             path([e.at(30 * cos(a), -LEGS, 30 * sin(a)), e.at(62 * cos(a), -LEGS, 62 * sin(a))]))
    fill('j600,opacity=0.85', ring(29, -LEGS)); fill('j200', ring(27.6, -LEGS)); fill('j600,opacity=0.55', ring(26, -LEGS))
    for i in range(24):
        a = i * pi / 12
        fill('h400', ring(0.8, -LEGS, 27 * cos(a), 27 * sin(a), 10))
    # strings of lights
    pole = lambda i: (44 * cos(i * pi / 3 + 0.26), 44 * sin(i * pi / 3 + 0.26))
    for i in range(6):
        (x, z), (x2, z2) = pole(i), pole(i + 1)
        if e.near(x, z) > 8: continue
        foot, top = e.at(x, -LEGS, z), e.at(x, 17, z)
        top = (foot[0], top[1])
        draw('n900,line width=2.2pt,line cap=round', path([foot, top]))
        if e.near(x2, z2) > 8: continue
        top2 = (e.at(x2, -LEGS, z2)[0], e.at(x2, 17, z2)[1])
        hang = lambda k: (top[0] + (top2[0] - top[0]) * k, top[1] + (top2[1] - top[1]) * k - 22 * k * (1 - k))
        draw('n900,line width=0.7pt', path([hang(k / 12) for k in range(13)]))
        for k in range(1, 7):
            o = hang(k / 7); o = (o[0], o[1] - 0.6)
            out.append(f'\\ifnum\\skyid>3 \\fill[h200,opacity=0.25] {pt(o)} circle (1.5);\\fi')
            fill('h400' if k % 2 == 0 else 'h200', f'{pt(o)} circle (0.62)')

    things = []
    def stool(x, z, h=-4):
        for a in (0.5, 2.6, 4.7):
            draw('n900,line width=1.8pt,line cap=round',
                 path([e.at(x + 1.6 * cos(a), h, z + 1.6 * sin(a)), e.at(x + 2.6 * cos(a), -LEGS, z + 2.6 * sin(a))]))
        fill('n900', ring(3.5, h - 0.5, x, z, 24)); fill('j600', ring(3.1, h - 0.2, x, z, 24)); fill('j400', ring(3.1, h + 0.4, x, z, 24))

    def person(i, who, x, z):
        stool(x, z)
        if who is None:
            ox, oy = e.at(x, 0.8, z)
            fill('n900', f'({ox:.2f},{oy:.2f}) circle (2.3)'); fill('h400', f'({ox:.2f},{oy:.2f}) circle (1.9)')
            fill('n800', f'({ox-1:.2f},{oy-.25:.2f}) rectangle ++(2,0.5) ({ox-.25:.2f},{oy-1:.2f}) rectangle ++(0.5,2)')
            return
        if who == 0:  # the monkey
            ox, oy = e.at(x, -3.8, z)
            out.append(f'\\Monkey{{{ox:.2f}}}{{{oy:.2f}}}{{{4.6 * e.size(x, 0, z):.2f}}}')
            return
        pid, pose = who if isinstance(who, tuple) else (who, 0)
        ox, oy = e.at(x, -4, z); s = 5.6 * e.size(x, 0, z); y = oy - 0.34 * s
        out.append(f'\\begin{{scope}}\\clip ({ox-9:.2f},{oy-.3:.2f}) rectangle ++(18,20);\\Guy{{{pid}}}{{{ox:.2f}}}{{{y:.2f}}}{{{s:.2f}}}{{{pose}}}\\end{{scope}}')
        if e.near(x, z) > 7:
            hair = {4: 'h400', 5: 'j400', 6: 'h400'}.get(pid, 'hair')
            out.append(f'{{\\skybase\\fill[{hair}] ({ox:.2f},{y+1.62*s:.2f}) ellipse ({.52*s:.2f} and {.58*s:.2f});}}')

    def prop(angle, r, how):
        x, z = r * cos(angle), r * sin(angle)
        if e.near(x, z) < 14:
            ox, oy = e.at(x, -LEGS, z)
            things.append((e.near(x, z), lambda: how(ox, oy, e.size(x, -LEGS, z))))

    def plant(x, y, s):
        s *= 1.5
        for dx, dy in ((-1.6, 4.4), (0, 5.6), (1.6, 4.4)):
            fill('j600', f'({x:.2f},{y+2*s:.2f}) .. controls ({x+dx*s-.9*s:.2f},{y+(dy-1)*s:.2f}) .. ({x+dx*s:.2f},{y+dy*s:.2f}) .. controls ({x+dx*s+.9*s:.2f},{y+(dy-1.4)*s:.2f}) .. cycle')
        fill('h400', f'({x:.2f},{y+5.7*s:.2f}) circle ({.7*s:.2f})')
        fill('h600', path([(x-1.5*s, y+2.3*s), (x+1.5*s, y+2.3*s), (x+1.1*s, y), (x-1.1*s, y)]) + ' -- cycle')
        fill('h800', f'({x-1.7*s:.2f},{y+1.9*s:.2f}) rectangle ++({3.4*s:.2f},{.8*s:.2f})')

    def owl(x, y, s):
        fill('n900', f'({x-.5*s:.2f},{y:.2f}) rectangle ++({s:.2f},{6*s:.2f})')
        out.append(f'\\Judge{{1}}{{{x:.2f}}}{{{y+5.6*s:.2f}}}{{{3.7*s:.2f}}}')

    prop(-2.3, 36, owl)
    prop(-0.75, 35, lambda x, y, s: out.append(f'\\Judge{{2}}{{{x:.2f}}}{{{y:.2f}}}{{{5*s:.2f}}}'))
    if 0 not in seats: prop(1.15, 34, lambda x, y, s: out.append(f'\\Monkey{{{x:.2f}}}{{{y:.2f}}}{{{5*s:.2f}}}'))
    prop(1.75, 33, lambda x, y, s: out.append(f'\\Cat{{{x:.2f}}}{{{y:.2f}}}{{{4.6*s:.2f}}}'))
    for a in (-1.5, 0.2, 2.45, 3.4): prop(a, 41, plant)

    def table():
        r, t = 15, 1.7
        fill('n900,opacity=0.2', ring(r * 1.12, -LEGS)); fill('n900', ring(r * 0.46, -LEGS + 0.3)); fill('h800', ring(r * 0.43, -LEGS + 0.8))
        (ax, ay), (bx, by), w = e.at(0, -LEGS + 0.8, 0), e.at(0, -t, 0), r * 0.13
        fill('h800', path([(ax - w * 1.5, ay), (ax + w * 1.5, ay), (bx + w, by), (bx - w, by)]) + ' -- cycle')
        for grow, c in ((0.45, 'n900'), (0, 'h800')):
            for i in range(6): fill(c, ring(r + grow, -t * i / 5 - (0.25 if grow else 0)))
        fill('h600', ring(r, 0))
        for i in range(0, 12, 2):
            arc = [e.at(r * .93 * cos(i * pi / 6 + k * pi / 24), 0, r * .93 * sin(i * pi / 6 + k * pi / 24)) for k in range(5)]
            fill('h800,opacity=0.13', path([e.at(0, 0, 0)] + arc) + ' -- cycle')
        draw('h800,opacity=0.5,line width=0.7pt', ring(r * .93, 0))
        fill('h400,opacity=0.35', ring(r * .76, 0)); fill('h200,opacity=0.35', ring(r * .45, 0))
        for x, z, w, c, d in ((-3.4, -1.6, 5.6, 'h100', -24), (1.4, 2.2, 6.4, 'c050', 14)):
            a = d * pi / 180
            p = lambda dx, dz: e.at(x + dx * w * cos(a) - dz * w * sin(a), 0.15, z + dx * w * sin(a) + dz * w * cos(a))
            page = [p(-.5, -.36), p(.5, -.36), p(.5, .36), p(-.5, .36)]
            fill('n900,opacity=0.4', path([(q[0] + .2, q[1] - .45) for q in page]) + ' -- cycle'); fill(c, path(page) + ' -- cycle')
            draw('h800,opacity=0.55,line width=0.7pt', path([p(-.34, -.13), p(.28, -.13)])); draw('h800,opacity=0.55,line width=0.7pt', path([p(-.34, .12), p(.06, .12)]))

    things.append((0, table))
    n = len(seats)
    for i, who in enumerate(seats):
        a = -pi / 2 + 2 * pi * i / n
        x, z = 21 * cos(a), 21 * sin(a)
        things.append((e.near(x, z), lambda i=i, who=who, x=x, z=z: person(i, who, x, z)))
        if who is not None:
            gx, gz = 10.4 * cos(a + .24), 10.4 * sin(a + .24)
            things.append((0.01 + e.near(gx, gz) * 1e-4, lambda gx=gx, gz=gz: out.append(
                '\\Chai{%.2f}{%.2f}{%.2f}{%d}' % (*e.at(gx, 0, gz), 1.6 * e.size(gx, 0, gz), chai))))
    for _, d in sorted(things, key=lambda t: t[0]): d()
    return f'\\newcommand{{\\{name}}}{{%\n' + '%\n'.join(out) + '}\n'


friends = [2, 3, 4, 6, 5, 7, None]
open('screens/terrace.tex', 'w', encoding='utf8', newline='\n').write(
    '% Written by terrace.py. Do not edit by hand.\n'
    # floor line, how far the houses have moved, where the sun stands
    '\\newcommand{\\TerrT}[3]{\\fill[skyB] (0,0) rectangle (56,-118);\\shade[top color=skyT,middle color=skyM,bottom color=skyB] (0,0) rectangle (56,#1);'
    '\\pgfmathsetmacro{\\hz}{-(#1)}\\Weather{56}{\\hz}{1}\\ifnum\\skyid<3 \\Sun{#3}{-21}{3.4}\\fi'
    '\\begin{scope}\\clip (0,0) rectangle (56,-118);\\Roofs{#2}{#1}{1}{1}\\end{scope}'
    '\\fill[skyR!70!n900] (0,#1+1.6) rectangle (56,#1);\\shade[top color=skyF,bottom color=skyG] (0,#1) rectangle (56,-118);}\n'
    + scene('TerraceHome', 0, .5, friends)
    + scene('TerraceNight', 0, .5, [3, 0, None, None, None])
    + scene('TerraceTurned', 2.6, .5, friends)
    + scene('TerraceAbove', .7, 1.1, friends, chai=4)
    + scene('TerraceTalk', 0, .3, [(2, 2), 3, 4, 6, 5, 7, None])
    + scene('TerraceWelcome', 0, .5, [5, 3, None, 4, 7], cy=60))

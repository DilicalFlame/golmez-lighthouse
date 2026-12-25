"""Every sum in the payments document. Change a price here, run it, and the tables follow.
Run from the specification folder: python payments/money.py   (writes payments/numbers.tex)"""
PLAY, GATE, GST, USD = 0.15, 0.02 * 1.18, 0.18, 92.3   # Google's fee, Razorpay with tax, tax, rupees in a dollar
SARVAM, WHISPER = 0.49, 0.04 * USD / 60                 # rupees for a minute of speech
OWL = 0.19                                              # two readings and the safety check, from the first spec
SPEECH = {'Quick': 1.33, 'Full': 6.75, 'Deep': 22.5}    # minutes people really speak

def sitting(pace, minute): return SPEECH[pace] * minute + OWL

# name: price, sold through, cost of delivering one
ITEMS = {
    'Cup': (29, 'play', 0), 'Chair': (49, 'play', 0), 'Place': (99, 'play', 0), 'Round of chai': (19, 'play', 0),
    'Open house, 4 tables': (49, 'play', 4 * sitting('Full', SARVAM)),
    'House, a month, 8 sittings': (149, 'play', 8 * sitting('Full', SARVAM)),
    'House, a year, 96 sittings': (999, 'play', 96 * sitting('Full', SARVAM)),
    'A3 print, posted': (299, 'web', 160 - 34 * 1.18),  # the printer's total without cash on delivery
    'Group of 40, 2 rounds': (499, 'web', 10 * sitting('Full', SARVAM)),
    'Group of 120, 2 rounds': (1499, 'web', 30 * sitting('Full', SARVAM)),
    'Café, a month, 60 sittings': (499, 'web', 60 * sitting('Full', SARVAM)),
    'Office session, 40 people': (2999, 'web', 10 * sitting('Full', SARVAM)),
}

def left(price, way, cost, gst=False):
    net = price / (1 + GST) if gst else price
    fee = net * PLAY if way == 'play' else price * GATE
    return net - fee - cost

def rs(x, d=2): return ('less ' if x < 0 else '') + '₹' + f'{abs(x):,.{d}f}'

# invented sales in a month with 10,000 people who play
SALES = {
    'Careful': {'Cup': 10, 'Chair': 25, 'Place': 15, 'Round of chai': 15, 'Open house, 4 tables': 10, 'House, a month, 8 sittings': 5, 'A3 print, posted': 1, 'Group of 40, 2 rounds': 1, 'Office session, 40 people': 0, 'Café, a month, 60 sittings': 0},
    'Middle': {'Cup': 40, 'Chair': 80, 'Place': 60, 'Round of chai': 60, 'Open house, 4 tables': 40, 'House, a month, 8 sittings': 30, 'A3 print, posted': 6, 'Group of 40, 2 rounds': 6, 'Office session, 40 people': 1, 'Café, a month, 60 sittings': 2},
    'Hopeful': {'Cup': 90, 'Chair': 180, 'Place': 140, 'Round of chai': 150, 'Open house, 4 tables': 100, 'House, a month, 8 sittings': 80, 'A3 print, posted': 20, 'Group of 40, 2 rounds': 15, 'Office session, 40 people': 4, 'Café, a month, 60 sittings': 6},
}
FREE = 6000  # sittings: 10,000 people, three evenings each, five at a table

def month(s, minute):
    looks = sum(n * left(*ITEMS[k]) for k, n in s.items() if k in ('Cup', 'Chair', 'Place', 'Round of chai'))
    hosts = sum(n * left(*ITEMS[k]) for k, n in s.items() if k.startswith(('Open', 'House')))
    paper = sum(n * left(*ITEMS[k]) for k, n in s.items() if k.startswith('A3'))
    group = sum(n * left(*ITEMS[k]) for k, n in s.items() if k.startswith(('Group', 'Office', 'Café')))
    return looks, hosts, paper, group, -FREE * sitting('Full', minute)

out = []
def table(name, cols, head, rows):
    out.append(f'\\newcommand{{\\{name}}}{{\\begin{{center}}\\small\\begin{{tabular}}{{@{{}}{cols}@{{}}}}\\toprule ' + ' & '.join(f'\\hd{{{h}}}' for h in head) + ' \\\\ \\midrule ' + ' '.join(' & '.join(r) + ' \\\\' for r in rows) + ' \\bottomrule\\end{tabular}\\end{center}}')

table('TabCost', 'lrrrr', ['Pace', 'Speech', 'Old spec, ₹1.50', 'Sarvam, ₹0.49', f'Whisper on Groq, ₹{WHISPER:.2f}'],
      [[p, f'{m:.2f} min', rs(sitting(p, 1.5)), rs(sitting(p, SARVAM)), rs(sitting(p, WHISPER))] for p, m in SPEECH.items()])
table('TabLeft', 'lrrrr', ['Item', 'Price', 'Cost to deliver', 'Left', 'Left if GST applies'],
      [[k.replace('&', '\\&'), rs(p, 0), rs(c), rs(left(p, w, c)), rs(left(p, w, c, True))] for k, (p, w, c) in ITEMS.items()])
rows, tot = [], {}
for i, name in enumerate(['Looks and rounds of chai', 'Open houses and houses', 'Prints', 'Groups, offices and cafés']):
    rows.append([name] + [rs(month(s, WHISPER)[i], 0) for s in SALES.values()])
rows.append([f'{FREE:,} free sittings, captions by Whisper'] + [rs(month(s, WHISPER)[4], 0) for s in SALES.values()])
rows.append(['\\hd{Left before tax and servers}'] + ['\\hd{' + rs(sum(month(s, WHISPER)), 0) + '}' for s in SALES.values()])
rows.append(['The same month with Sarvam'] + [rs(sum(month(s, SARVAM)), 0) for s in SALES.values()])
rows.append(['Things sold, for each 100 people'] + [f'{sum(s.values()) / 100:.1f}' for s in SALES.values()])
table('TabMonth', 'lrrr', ['A month with 10,000 people'] + list(SALES), rows)
out.append(f'\\newcommand{{\\WhisperMin}}{{{rs(WHISPER)}}}\\newcommand{{\\FullSarvam}}{{{rs(sitting("Full", SARVAM))}}}\\newcommand{{\\FullWhisper}}{{{rs(sitting("Full", WHISPER))}}}\\newcommand{{\\DeepSarvam}}{{{rs(sitting("Deep", SARVAM))}}}')

if __name__ == '__main__':
    assert abs(left(100, 'play', 0) - 85) < 1e-9 and left(118, 'play', 0, True) == 85   # the fee and the tax come off in the right order
    assert all(left(*i) > 0 for i in ITEMS.values()), 'something is sold at a loss'
    open('payments/numbers.tex', 'w', encoding='utf8', newline='\n').write('% Written by payments/money.py. Do not edit.\n' + '\n'.join(out) + '\n')

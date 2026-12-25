"""Brings the app's drawn pictures into the design book as screens/pics/<icon name>.png.

1. In golmez_flutter, with GOLMEZ_PICS set to an empty folder, run the test 'every drawn picture'.
2. python pics.py THAT_FOLDER path/to/golmez_flutter/lib/kit/pics.dart"""
import re
import shutil
import sys
from pathlib import Path

# This book names icons as Font Awesome 5 does, the app as version 6.
OLD = {
    'random': 'shuffle', 'dot-circle': 'circleDot', 'bullseye': 'circleDot', 'th-large': 'tableCellsLarge',
    'project-diagram': 'diagramProject', 'exclamation-triangle': 'triangleExclamation', 'exclamation-circle': 'exclamation',
    'sliders-h': 'sliders', 'globe-asia': 'earthAsia', 'home': 'house', 'university': 'buildingColumns',
    'heart': 'solidHeart', 'heart-broken': 'heartCrack', 'adjust': 'circleHalfStroke', 'times': 'xmark',
    'redo': 'arrowRotateRight', 'sync': 'arrowsRotate', 'quote-right': 'quoteLeft', 'hand-paper': 'hand',
    'user-friends': 'userGroup', 'ellipsis-h': 'ellipsis', 'calendar': 'calendarWeek', 'check-circle': 'circleCheck',
    'star': 'solidStar', 'info-circle': 'gavel', 'list-ol': 'listOl', 'sort-numeric-up': 'listOl', 'list': 'listOl',
    'pencil-ruler': 'penRuler', 'theater-masks': 'masksTheater', 'magic': 'wandMagicSparkles',
    'question': 'comment', 'font': 'comments', 'volume-up': 'bullhorn', 'mug-hot': 'mugHot', 'whatsapp': 'phone',
    'map-marker-alt': 'route', 'battery-half': 'clock',
}


def kebab(name): return re.sub(r'(?<!^)([A-Z])', r'-\1', name).lower()


if __name__ == '__main__':
    sheet, source = Path(sys.argv[1]), Path(sys.argv[2])
    names = re.findall(r'^  _F\.(\w+):', source.read_text(encoding='utf8'), re.M)
    assert len(names) == len(list(sheet.glob('*.png'))), 'pictures and names differ: draw them again'
    out = Path(__file__).parent / 'screens' / 'pics'
    out.mkdir(exist_ok=True)
    for i, name in enumerate(names):
        shutil.copy(sheet / f'{i}.png', out / f'{kebab(name)}.png')
    for old, new in OLD.items():
        shutil.copy(sheet / f'{names.index(new)}.png', out / f'{old}.png')

"""Builds a contact sheet of one portrait per actor id (dev tool).

usage: python actor_sheet.py <map_editor_cli.exe> <rom> <actors.txt> <out.png>
"""
import os
import subprocess
import sys
import tempfile

from PIL import Image, ImageDraw

def main():
    cli, rom, listing, out = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4]
    rows = []
    for line in open(listing, encoding='utf-8', errors='replace'):
        parts = line.split()
        if len(parts) < 7 or not parts[0].isdigit():
            continue
        actor = int(parts[0])
        portraits = parts[6]
        first = int(portraits.split(',')[0]) if portraits and portraits[0].isdigit() else -1
        rows.append((actor, first))
    rows = [r for r in rows if 0 <= r[0] <= 42]
    temp = tempfile.mkdtemp(prefix='sheet_')
    cell_w, cell_h = 64, 96
    cols = 8
    lines = (len(rows) + cols - 1) // cols
    sheet = Image.new('RGB', (cols * cell_w, lines * cell_h), (24, 25, 28))
    draw = ImageDraw.Draw(sheet)
    for index, (actor, portrait) in enumerate(rows):
        x = (index % cols) * cell_w
        y = (index // cols) * cell_h
        if portrait >= 0:
            path = os.path.join(temp, 'a%03d.png' % actor)
            subprocess.run([cli, '--sprite-png', rom, '0', str(portrait), path],
                           capture_output=True)
            if os.path.exists(path):
                image = Image.open(path).convert('RGBA')
                scale = min(cell_w / image.width, (cell_h - 16) / image.height)
                image = image.resize((max(1, int(image.width * scale)),
                                      max(1, int(image.height * scale))), Image.NEAREST)
                sheet.paste(image, (x, y + 16), image)
        draw.text((x + 2, y + 2), '%d:p%d' % (actor, portrait), fill=(230, 230, 235))
    sheet.save(out)
    print('sheet: %d actors -> %s (%dx%d)' % (len(rows), out, sheet.width, sheet.height))

if __name__ == '__main__':
    main()

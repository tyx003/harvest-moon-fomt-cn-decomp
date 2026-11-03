
import json, os
from PIL import Image, ImageDraw
OUT='D:/Gba/analysis/maps'
data=json.load(open(OUT+'/index.json'))
COLS=4; CW=520; CH=430
per=16
sheets=(len(data)+per-1)//per
for s in range(sheets):
    chunk=data[s*per:(s+1)*per]
    rows=(len(chunk)+COLS-1)//COLS
    sheet=Image.new('RGB',(COLS*CW, rows*CH),(20,20,30))
    dr=ImageDraw.Draw(sheet)
    for k,it in enumerate(chunk):
        im=Image.open(it['file'])
        im.thumbnail((CW-12,CH-34))
        x=(k%COLS)*CW+6; y=(k//COLS)*CH+6
        sheet.paste(im,(x,y))
        dr.rectangle([x-2,y-2,x+im.width+2,y+im.height+2],outline=(90,90,110))
        dr.text((x+4,y+CH-26),'id %d   %dx%d'%(it['id'],it['w'],it['h']),fill=(255,220,120))
    fn=OUT+'/_sheet_%d.png'%(s+1)
    sheet.save(fn)
    print(fn, sheet.width, sheet.height, len(chunk))

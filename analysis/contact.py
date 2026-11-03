
import json, os
from PIL import Image, ImageDraw
OUT='D:/Gba/analysis/maps'
data=json.load(open(OUT+'/index.json'))
COLS=8; CW=300; CH=210
rows=(len(data)+COLS-1)//COLS
sheet=Image.new('RGB',(COLS*CW, rows*CH),(25,25,35))
dr=ImageDraw.Draw(sheet)
for k,it in enumerate(data):
    im=Image.open(it['file'])
    im.thumbnail((CW-10,CH-26))
    x=(k%COLS)*CW+5; y=(k//COLS)*CH+5
    sheet.paste(im,(x,y))
    dr.text((x+2,y+CH-22),'id %d  %dx%d'%(it['id'],it['w'],it['h']),fill=(255,220,120))
sheet.save(OUT+'/_contact_sheet.png')
print('总览 %d 张, %dx%d' % (len(data), sheet.width, sheet.height))

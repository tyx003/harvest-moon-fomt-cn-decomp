import os, json
from PIL import Image, ImageDraw
D='D:/Gba/analysis/out/portraits'
man=json.load(open(os.path.join(D,'manifest.json')))
COLS=16; CELL=72
rows=(len(man)+COLS-1)//COLS
sheet=Image.new('RGB',(COLS*CELL, rows*(CELL+10)),(0,0,0))
dr=ImageDraw.Draw(sheet)
for k,m in enumerate(man):
    x=(k%COLS)*CELL; y=(k//COLS)*(CELL+10)
    p=os.path.join(D,m.get('file',''))
    if os.path.exists(p):
        im=Image.open(p).convert('RGB')
        im.thumbnail((CELL-4,CELL-4),Image.NEAREST)
        sheet.paste(im,(x+2,y+10+2))
    dr.text((x+2,y),str(m['id']),fill=(255,255,0))
sheet.save('D:/Gba/analysis/out/all_portraits.png'); print(sheet.size)
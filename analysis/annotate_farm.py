
from PIL import Image, ImageDraw
im = Image.open('D:/Gba/analysis/maps3/map_00.png').convert('RGB')
d = ImageDraw.Draw(im)
# 出口格 (37,4)-(47,5)  每格 8px
d.rectangle([37*8, 4*8, 48*8-1, 6*8-1], outline=(255,0,0), width=4)
# (30,87)-(35,87)
d.rectangle([30*8, 87*8, 36*8-1, 88*8-1], outline=(0,0,255), width=4)
im.save('D:/Gba/analysis/farm_exits.png')
print('saved', im.size)

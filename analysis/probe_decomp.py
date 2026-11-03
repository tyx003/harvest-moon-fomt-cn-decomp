
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress as D
rom=open('D:/Gba/HMCN.gba','rb').read()
print('decompress API:', [x for x in dir(D) if not x.startswith('_')])
print('unpack doc:', (D.unpack.__doc__ or '')[:200])

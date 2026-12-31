"""Puts the icon and the keyboard library into a built float.exe, which Blood cannot do by itself:
python logo/stamp.py float.exe keys.dll"""
import ctypes, struct, sys
from ctypes import wintypes as w
from pathlib import Path

k = ctypes.WinDLL("kernel32", use_last_error=True)
k.BeginUpdateResourceW.restype = w.HANDLE
k.BeginUpdateResourceW.argtypes = [w.LPCWSTR, w.BOOL]
k.UpdateResourceW.argtypes = [w.HANDLE, ctypes.c_void_p, ctypes.c_void_p, w.WORD, ctypes.c_char_p, w.DWORD]
k.EndUpdateResourceW.argtypes = [w.HANDLE, w.BOOL]

ico = (Path(__file__).parent / "float.ico").read_bytes()
count = struct.unpack_from("<H", ico, 4)[0]
group = struct.pack("<HHH", 0, 1, count)
at = k.BeginUpdateResourceW(sys.argv[1], False)
ok = bool(at)
for n in range(1, count + 1):
    head = ico[6 + (n - 1) * 16 : 6 + n * 16]
    size, offset = struct.unpack_from("<II", head, 8)
    ok = ok and k.UpdateResourceW(at, 3, n, 0, ico[offset : offset + size], size)
    group += head[:12] + struct.pack("<H", n)
library = Path(sys.argv[2]).read_bytes()
ok = ok and k.UpdateResourceW(at, 10, 1, 0, library, len(library))
ok = ok and k.UpdateResourceW(at, 14, 1, 0, group, len(group)) and k.EndUpdateResourceW(at, False)
sys.exit(None if ok else f"nothing was added: error {ctypes.get_last_error()}")

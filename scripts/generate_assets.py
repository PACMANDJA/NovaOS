#!/usr/bin/env python3
"""Generate runtime PNG assets from source definitions to avoid storing binaries in git."""
import struct
import zlib
from pathlib import Path

def write_png(path: Path, width: int, height: int, pixel_fn):
    raw = b''
    for y in range(height):
        row = bytearray([0])
        for x in range(width):
            r, g, b = pixel_fn(x, y, width, height)
            row.extend((r, g, b))
        raw += bytes(row)

    def chunk(tag: bytes, data: bytes) -> bytes:
        return (struct.pack('!I', len(data)) + tag + data +
                struct.pack('!I', zlib.crc32(tag + data) & 0xffffffff))

    png = b'\x89PNG\r\n\x1a\n'
    png += chunk(b'IHDR', struct.pack('!IIBBBBB', width, height, 8, 2, 0, 0, 0))
    png += chunk(b'IDAT', zlib.compress(raw, 9))
    png += chunk(b'IEND', b'')
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(png)

def splash_color(x, y, w, h):
    neon = 40 + ((x + y) % 70)
    return (8, 14, min(neon, 120))

def wallpaper_color(x, y, w, h):
    r = 8 + (x * 20 // max(1, w))
    g = 12 + (y * 30 // max(1, h))
    b = 30 + ((x + y) * 50 // max(1, w + h))
    return (r, g, b)

def main():
    root = Path(__file__).resolve().parent.parent
    write_png(root / 'iso/boot/grub/novos-splash.png', 640, 360, splash_color)
    write_png(root / 'config/includes.chroot/boot/grub/novos-splash.png', 640, 360, splash_color)
    write_png(root / 'wallpapers/novos-wallpaper.png', 1280, 720, wallpaper_color)
    write_png(root / 'config/includes.chroot/usr/share/backgrounds/novos/wallpaper.png', 1280, 720, wallpaper_color)
    print('Generated splash/wallpaper PNG assets.')

if __name__ == '__main__':
    main()

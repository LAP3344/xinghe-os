#!/usr/bin/env python3
"""星河 OS 壁纸生成器 - 纯 Pillow，无需外部素材。
用法: python3 brand/make_wallpaper.py [输出路径] [宽] [高]
"""
import math
import random
import sys

from PIL import Image, ImageDraw, ImageFilter

W, H = 1920, 1080
if len(sys.argv) > 2:
    W, H = int(sys.argv[2]), int(sys.argv[3])
OUT = sys.argv[1] if len(sys.argv) > 1 else "wallpaper.png"

# 配色：深空底 + 星云青紫 + 星光
DEEP = (8, 13, 30)
MID = (20, 30, 62)
NEBULA_TEAL = (79, 209, 197)
NEBULA_VIOLET = (124, 111, 240)
STAR = (247, 250, 252)

random.seed(20261130)

img = Image.new("RGB", (W, H), DEEP)
px = img.load()

# 垂直渐变：上深下略亮
for y in range(H):
    t = y / H
    base = tuple(int(DEEP[i] * (1 - t) + MID[i] * t) for i in range(3))
    for x in range(W):
        px[x, y] = base

# 星云带：两条斜向柔光，用模糊图层叠加
neb = Image.new("RGBA", (W, H), (0, 0, 0, 0))
d = ImageDraw.Draw(neb)
for cx, cy, rx, ry, color, alpha in [
    (W * 0.62, H * 0.32, W * 0.42, H * 0.20, NEBULA_TEAL, 70),
    (W * 0.38, H * 0.70, W * 0.40, H * 0.24, NEBULA_VIOLET, 62),
]:
    d.ellipse(
        [cx - rx, cy - ry, cx + rx, cy + ry],
        fill=(color[0], color[1], color[2], alpha),
    )
neb = neb.filter(ImageFilter.GaussianBlur(radius=min(W, H) * 0.14))
img = Image.alpha_composite(img.convert("RGBA"), neb).convert("RGB")

# 星点：数量随面积缩放，亮度分三档
d = ImageDraw.Draw(img, "RGBA")
star_count = int(W * H / 2600)
for _ in range(star_count):
    x = random.randint(0, W - 1)
    y = random.randint(0, H - 1)
    r = random.random()
    if r < 0.90:
        radius, alpha = 1, random.randint(70, 150)
    elif r < 0.98:
        radius, alpha = 2, random.randint(120, 200)
    else:
        radius, alpha = 3, random.randint(180, 245)
    d.ellipse([x - radius, y - radius, x + radius, y + radius], fill=(*STAR, alpha))

# 几颗主星带十字光芒
for sx, sy, s in [
    (W * 0.76, H * 0.26, 14),
    (W * 0.24, H * 0.62, 10),
]:
    d.ellipse([sx - s / 2, sy - s / 2, sx + s / 2, sy + s / 2], fill=(*STAR, 235))
    d.line([sx - s * 2, sy, sx + s * 2, sy], fill=(*STAR, 60), width=1)
    d.line([sx, sy - s * 2, sx, sy + s * 2], fill=(*STAR, 60), width=1)

img.save(OUT, "PNG", optimize=True)
print(f"已生成 {OUT} ({W}x{H})")

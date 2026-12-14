#!/usr/bin/env python3
"""Generates launcher icons, splash and Play Store graphics from ../asset/logo.

Run from mobile/:  python3 tool/generate_brand_assets.py
Needs Pillow. Source files are never modified; outputs are overwritten.
"""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
LOGO = ROOT.parent / "asset" / "logo"
RES = ROOT / "android/app/src/main/res"
IOS = ROOT / "ios/Runner/Assets.xcassets"
STORE = ROOT / "store/play"
IMAGES = ROOT / "assets/images"

# Brand gradient (docs/color-guidelines.md, sihr-app-icon.svg): cobalt -> navy.
STOPS = [(0.0, (0x25, 0x63, 0xEB)), (0.52, (0x1A, 0x35, 0x7A)), (1.0, (0x0F, 0x1E, 0x3D))]


def gradient(w: int, h: int) -> Image.Image:
    """Diagonal (top-left -> bottom-right) brand gradient, opaque."""
    img = Image.new("RGB", (w, h))
    px = img.load()
    denom = float(w + h - 2) or 1.0
    for y in range(h):
        for x in range(w):
            t = (x + y) / denom
            for (t0, c0), (t1, c1) in zip(STOPS, STOPS[1:]):
                if t <= t1:
                    k = (t - t0) / (t1 - t0)
                    px[x, y] = tuple(round(a + (b - a) * k) for a, b in zip(c0, c1))
                    break
    return img


def wordmark_white() -> Image.Image:
    return Image.open(LOGO / "sihr-logo-white.png").convert("RGBA")


def trim(img: Image.Image) -> Image.Image:
    box = img.getchannel("A").getbbox()
    return img.crop(box) if box else img


def fit(img: Image.Image, max_w: int, max_h: int) -> Image.Image:
    img = trim(img)
    scale = min(max_w / img.width, max_h / img.height)
    return img.resize((max(1, round(img.width * scale)), max(1, round(img.height * scale))), Image.LANCZOS)


def center(canvas: Image.Image, layer: Image.Image, dy: int = 0) -> Image.Image:
    out = canvas.copy().convert("RGBA")
    out.alpha_composite(layer, ((out.width - layer.width) // 2, (out.height - layer.height) // 2 + dy))
    return out


def full_bleed_icon(size: int, width_ratio: float = 0.66) -> Image.Image:
    """Square, opaque icon: gradient + white wordmark (stores/OS apply the mask)."""
    bg = gradient(size, size)
    mark = fit(wordmark_white(), round(size * width_ratio), size)
    return center(bg, mark).convert("RGB")


def save(img: Image.Image, path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    img.save(path, optimize=True)


def android() -> None:
    legacy = {"mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192}
    adaptive = {"mdpi": 108, "hdpi": 162, "xhdpi": 216, "xxhdpi": 324, "xxxhdpi": 432}
    master = Image.open(LOGO / "sihr-app-icon-1024.png").convert("RGBA")
    for d, px in legacy.items():
        save(master.resize((px, px), Image.LANCZOS), RES / f"mipmap-{d}/ic_launcher.png")
    for d, px in adaptive.items():
        # Adaptive icons are masked to the central 66dp of 108dp: keep the wordmark inside it.
        save(gradient(px, px), RES / f"mipmap-{d}/ic_launcher_background.png")
        fg = Image.new("RGBA", (px, px), (0, 0, 0, 0))
        mark = fit(wordmark_white(), round(px * 0.52), round(px * 0.40))
        save(center(fg, mark), RES / f"mipmap-{d}/ic_launcher_foreground.png")
    # Splash icon (Android 12+ and legacy launch drawable): wordmark only, transparent.
    for d, px in {"mdpi": 192, "hdpi": 288, "xhdpi": 384, "xxhdpi": 576, "xxxhdpi": 768}.items():
        fg = Image.new("RGBA", (px, px), (0, 0, 0, 0))
        mark = fit(wordmark_white(), round(px * 0.56), round(px * 0.40))
        save(center(fg, mark), RES / f"drawable-{d}/splash_logo.png")


def ios() -> None:
    import json

    contents = json.loads((IOS / "AppIcon.appiconset/Contents.json").read_text())
    cache: dict[int, Image.Image] = {}
    for item in contents["images"]:
        base = float(item["size"].split("x")[0])
        px = round(base * int(item["scale"].rstrip("x")))
        if px not in cache:
            cache[px] = full_bleed_icon(px)  # iOS rejects icons with alpha
        save(cache[px], IOS / "AppIcon.appiconset" / item["filename"])
    # Launch image: white wordmark, centered by LaunchScreen.storyboard on a brand background.
    for name, scale in {"LaunchImage.png": 1, "LaunchImage@2x.png": 2, "LaunchImage@3x.png": 3}.items():
        w, h = 200 * scale, 84 * scale
        canvas = Image.new("RGBA", (w, h), (0, 0, 0, 0))
        save(center(canvas, fit(wordmark_white(), w, h)), IOS / "LaunchImage.imageset" / name)


def store() -> None:
    save(full_bleed_icon(512), STORE / "ic_launcher_512.png")
    # Feature graphic 1024x500 (no alpha).
    w, h = 1024, 500
    bg = gradient(w, h).convert("RGBA")
    mark = fit(wordmark_white(), 520, 220)
    bg.alpha_composite(mark, ((w - mark.width) // 2, 120))
    draw = ImageDraw.Draw(bg)
    try:
        font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 30)
    except OSError:
        font = ImageFont.load_default()
    text = "WORKFORCE OPERATIONS, VERIFIED"
    spaced = " ".join(text) if False else text
    tw = draw.textlength(spaced, font=font)
    draw.text(((w - tw) / 2, 380), spaced, font=font, fill=(0xBF, 0xDB, 0xFE, 255))
    save(bg.convert("RGB"), STORE / "feature_graphic_1024x500.png")


def app_images() -> None:
    for name in ["sihr-logo-white.png", "sihr-logo-primary.png", "sihr-app-icon-1024.png"]:
        save(Image.open(LOGO / name).convert("RGBA"), IMAGES / name)


if __name__ == "__main__":
    android()
    ios()
    store()
    app_images()
    print("done")

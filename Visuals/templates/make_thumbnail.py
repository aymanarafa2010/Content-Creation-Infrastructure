#!/usr/bin/env python3
# ============================================================
# اسم الملف: make_thumbnail.py
# بيعمل إيه: بياخد صورة، يظبطها على مقاس الغلاف الرأسي (1080×1920)،
#            ويحط عليها عنوان مكتوب بخط عربي واضح فوق الصورة.
# محتاج إيه:
#   1) Pillow:  pip install pillow
#   2) خط عربي على الجهاز:  sudo apt install fonts-noto-core
#      (لو مفيش خط عربي، النص هيطلع مقطّع الحروف)
# طريقة الاستخدام:
#   python3 make_thumbnail.py background.jpg "عنوان الفيديو" cover.jpg
# حالة التمبلت: متجرب وشغال
# ============================================================
import sys
from pathlib import Path

try:
    from PIL import Image, ImageDraw, ImageFont, ImageFilter, features
except ImportError:
    sys.exit("Pillow مش متثبت. ثبته بالأمر: pip install pillow")

W, H = 1080, 1920

FONT_CANDIDATES = [
    "/usr/share/fonts/truetype/noto/NotoSansArabic-Bold.ttf",
    "/usr/share/fonts/truetype/noto/NotoSansArabic-Regular.ttf",
    "/usr/share/fonts/truetype/amiri/Amiri-Bold.ttf",
    "/usr/share/fonts/opentype/noto/NotoNaskhArabic-Bold.ttf",
    "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf",
]


def pick_font(size):
    for path in FONT_CANDIDATES:
        if Path(path).exists():
            return ImageFont.truetype(path, size), path
    return ImageFont.load_default(), None


def cover(img, w, h):
    """يغطي المقاس بالكامل من غير تشويه: يقص الزيادة من النص."""
    ratio = max(w / img.width, h / img.height)
    img = img.resize((int(img.width * ratio) + 1, int(img.height * ratio) + 1), Image.LANCZOS)
    left = (img.width - w) // 2
    top = (img.height - h) // 2
    return img.crop((left, top, left + w, top + h))


def wrap(draw, text, font, max_width):
    words = text.split()
    lines, current = [], ""
    for word in words:
        trial = (current + " " + word).strip()
        if draw.textlength(trial, font=font) <= max_width or not current:
            current = trial
        else:
            lines.append(current)
            current = word
    if current:
        lines.append(current)
    return lines


def main():
    if len(sys.argv) < 4:
        sys.exit("الاستخدام: python3 make_thumbnail.py <صورة> <عنوان> <ملف الخروج>")
    src, title, out = sys.argv[1], sys.argv[2], sys.argv[3]

    base = cover(Image.open(src).convert("RGB"), W, H)

    # تعتيم أسفل الصورة عشان النص يبان
    shade = Image.new("L", (W, H), 0)
    sdraw = ImageDraw.Draw(shade)
    for i in range(H // 2):
        y = H // 2 + i
        sdraw.line([(0, y), (W, y)], fill=int(180 * i / (H // 2)))
    black = Image.new("RGB", (W, H), (0, 0, 0))
    base = Image.composite(black, base, shade.filter(ImageFilter.GaussianBlur(12)))

    draw = ImageDraw.Draw(base)
    size = 96
    font, font_path = pick_font(size)
    while size > 40 and max(draw.textlength(l, font=font) for l in wrap(draw, title, font, W - 160)) > W - 160:
        size -= 6
        font, font_path = pick_font(size)

    lines = wrap(draw, title, font, W - 160)
    line_height = int(size * 1.35)
    total = line_height * len(lines)
    y = H - 220 - total

    # RTL لو Pillow مبني بـ raqm، وإلا نرسم عادي ونحذّر
    kwargs = {}
    if features.check("raqm"):
        kwargs = {"direction": "rtl", "language": "ar"}

    for line in lines:
        width = draw.textlength(line, font=font)
        x = (W - width) // 2
        draw.text((x, y), line, font=font, fill=(255, 255, 255),
                  stroke_width=4, stroke_fill=(0, 0, 0), **kwargs)
        y += line_height

    base.save(out, quality=92)
    print(f"خلص: {out}")
    if not features.check("raqm"):
        print("تحذير: Pillow عندك مبني من غير محرك raqm، فالحروف العربية ممكن تطلع مقطّعة. "
              "الحل: pip install arabic-reshaper python-bidi وتعديل السكريبت، أو استخدم نسخة Pillow فيها raqm.")
    if font_path is None:
        print("تحذير: مفيش خط عربي على الجهاز. ثبّت: sudo apt install fonts-noto-core")


if __name__ == "__main__":
    main()

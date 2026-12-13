#!/usr/bin/env python3
# ============================================================
# اسم الملف: remove_background.py
# بيعمل إيه: بياخد كل الصور في مجلد، ويشيل خلفيتها، ويحفظ نسخة
#            بخلفية شفافة (PNG) في مجلد اسمه out.
# محتاج إيه: rembg:  pip install "rembg[cpu,cli]"
#            (أول تشغيل بينزّل موديل، محتاج إنترنت مرة واحدة بس)
# طريقة الاستخدام:
#   python3 remove_background.py ./images
# حالة التمبلت: متجربش (rembg مش متثبت في البيئة اللي كتبت فيها القالب)
# ملاحظة: rembg فيه اختيار إنه يستخدم خدمة سحابية بمفتاح مدفوع.
#         السكريبت ده بيستخدم الموديل المحلي بس، من غير أي مفتاح.
# ============================================================
import sys
from pathlib import Path

try:
    from rembg import remove, new_session
except ImportError:
    sys.exit('rembg مش متثبت. ثبته بالأمر: pip install "rembg[cpu,cli]"')

EXTS = {".jpg", ".jpeg", ".png", ".webp"}


def main():
    if len(sys.argv) < 2:
        sys.exit("الاستخدام: python3 remove_background.py <مجلد الصور> [مجلد الخروج]")
    src = Path(sys.argv[1])
    dst = Path(sys.argv[2]) if len(sys.argv) > 2 else src / "out"
    dst.mkdir(parents=True, exist_ok=True)

    files = sorted(p for p in src.iterdir() if p.suffix.lower() in EXTS)
    if not files:
        sys.exit(f"مفيش صور في: {src}")

    session = new_session("u2net")
    for p in files:
        out = dst / (p.stem + "_nobg.png")
        out.write_bytes(remove(p.read_bytes(), session=session))
        print("تم:", out.name)

    print("خلص. الصور في:", dst)


if __name__ == "__main__":
    main()

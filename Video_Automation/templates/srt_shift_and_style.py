#!/usr/bin/env python3
# ============================================================
# اسم الملف: srt_shift_and_style.py
# بيعمل إيه: بياخد ملف ترجمة، يقدّم أو يأخّر التوقيت كله بعدد
#            ثواني، ويحوّله لصيغة ASS اللي بتدعم تظبيط الشكل
#            (الخط، اللون، الموضع).
# محتاج إيه: pysubs2:  pip install pysubs2
# طريقة الاستخدام:
#   python3 srt_shift_and_style.py subs.srt subs_fixed.ass --shift 0.5
#   --shift 0.5 معناه الترجمة تظهر بعد نص ثانية، و --shift -0.5 قبلها.
# حالة التمبلت: متجربش (pysubs2 مش متثبت في البيئة اللي كتبت فيها القالب)
# ============================================================
import argparse
import sys


def main():
    ap = argparse.ArgumentParser(description="تظبيط توقيت الترجمة وتحويلها لصيغة ASS")
    ap.add_argument("input")
    ap.add_argument("output")
    ap.add_argument("--shift", type=float, default=0.0, help="ثواني: موجب = تأخير، سالب = تقديم")
    ap.add_argument("--font", default="Noto Sans Arabic")
    ap.add_argument("--size", type=int, default=18)
    args = ap.parse_args()

    try:
        import pysubs2
    except ImportError:
        sys.exit("pysubs2 مش متثبت. ثبته بالأمر: pip install pysubs2")

    subs = pysubs2.load(args.input, encoding="utf-8")
    if args.shift:
        subs.shift(s=args.shift)

    style = subs.styles["Default"]
    style.fontname = args.font
    style.fontsize = args.size
    style.borderstyle = 1
    style.outline = 2
    style.shadow = 0
    style.alignment = pysubs2.Alignment.BOTTOM_CENTER

    subs.save(args.output)
    print(f"خلص: {args.output} ({len(subs)} سطر، إزاحة {args.shift} ثانية)")


if __name__ == "__main__":
    main()

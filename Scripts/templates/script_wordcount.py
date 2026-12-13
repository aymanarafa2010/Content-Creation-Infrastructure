#!/usr/bin/env python3
# ============================================================
# اسم الملف: script_wordcount.py
# بيعمل إيه: بيقرأ ملف السكريبت ويقولك عدد الكلمات، وقدّر مدة
#            الفيديو لو الكلام اتقال بسرعة عادية.
# محتاج إيه: بايثون بس، مفيش أي مكتبة تتثبت.
# طريقة الاستخدام:
#   python3 script_wordcount.py script.txt
#   python3 script_wordcount.py script.txt --wpm 160
# حالة التمبلت: متجرب وشغال
# ============================================================
import argparse
import sys


def main():
    ap = argparse.ArgumentParser(description="عدّ كلمات السكريبت وتقدير مدة الفيديو")
    ap.add_argument("file")
    ap.add_argument("--wpm", type=int, default=150, help="سرعة الكلام: كلمة في الدقيقة (افتراضي 150)")
    args = ap.parse_args()

    try:
        text = open(args.file, encoding="utf-8").read()
    except OSError as e:
        sys.exit(f"مش قادر أقرأ الملف: {e}")

    words = [w for w in text.split() if any(c.isalnum() for c in w)]
    count = len(words)
    if count == 0:
        sys.exit("الملف فاضي أو مفيش فيه كلمات")

    seconds = count / args.wpm * 60
    minutes, secs = divmod(int(round(seconds)), 60)
    print(f"عدد الكلمات: {count}")
    print(f"السرعة المفترضة: {args.wpm} كلمة في الدقيقة")
    print(f"المدة المتوقعة: {minutes} دقيقة و {secs} ثانية")
    print()
    if seconds < 25:
        print("قصير شوية لشورت. خلي الهدف 30 إلى 60 ثانية.")
    elif seconds <= 65:
        print("ده طول مناسب لشورت أو ريل.")
    else:
        print("ده أطول من شورت عادي. يا تقصّه، يا تعمله فيديو عادي.")


if __name__ == "__main__":
    main()

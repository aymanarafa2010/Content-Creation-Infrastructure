#!/usr/bin/env python3
# ============================================================
# اسم الملف: transcribe_to_srt.py
# بيعمل إيه: بياخد ملف صوت أو فيديو، ويطلع منه ملف ترجمة SRT
#            بالتوقيت، بالعربي أو بأي لغة تحددها.
# محتاج إيه: faster-whisper:  pip install faster-whisper
#            (أول تشغيل بينزّل موديل، محتاج إنترنت مرة واحدة بس)
# طريقة الاستخدام:
#   python3 transcribe_to_srt.py voice.wav subs.srt --lang ar
#   الموديل الافتراضي small. لو عايز دقة أعلى: --model medium
# حالة التمبلت: متجربش (faster-whisper مش متثبت في البيئة اللي كتبت فيها القالب)
# ============================================================
import argparse
import sys


def fmt_time(seconds: float) -> str:
    ms = int(round(seconds * 1000))
    h, ms = divmod(ms, 3_600_000)
    m, ms = divmod(ms, 60_000)
    s, ms = divmod(ms, 1000)
    return f"{h:02d}:{m:02d}:{s:02d},{ms:03d}"


def main():
    ap = argparse.ArgumentParser(description="تحويل صوت أو فيديو لملف ترجمة SRT")
    ap.add_argument("input", help="ملف الصوت أو الفيديو")
    ap.add_argument("output", nargs="?", default="subtitles.srt", help="ملف الخروج SRT")
    ap.add_argument("--lang", default="ar", help="لغة الكلام، ar للعربي")
    ap.add_argument("--model", default="small", help="حجم الموديل: tiny, base, small, medium, large-v3")
    args = ap.parse_args()

    try:
        from faster_whisper import WhisperModel
    except ImportError:
        sys.exit("faster-whisper مش متثبت. ثبته بالأمر: pip install faster-whisper")

    model = WhisperModel(args.model, device="cpu", compute_type="int8")
    segments, info = model.transcribe(args.input, language=args.lang, vad_filter=True)
    print(f"اللغة المكتشفة: {info.language} (ثقة {info.language_probability:.0%})")

    count = 0
    with open(args.output, "w", encoding="utf-8") as f:
        for i, seg in enumerate(segments, start=1):
            text = seg.text.strip()
            if not text:
                continue
            f.write(f"{i}\n{fmt_time(seg.start)} --> {fmt_time(seg.end)}\n{text}\n\n")
            count += 1

    print(f"خلص: {args.output} ({count} سطر ترجمة)")


if __name__ == "__main__":
    main()

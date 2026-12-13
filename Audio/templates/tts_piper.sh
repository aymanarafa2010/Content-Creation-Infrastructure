#!/usr/bin/env bash
# ============================================================
# اسم الملف: tts_piper.sh
# بيعمل إيه: بياخد ملف نص عادي ويحوّله لملف صوت WAV بكلام مسموع،
#            باستخدام Piper، اللي بيشتغل على جهازك من غير إنترنت.
# محتاج إيه:
#   1) Piper:  pip install piper-tts
#   2) ملف صوت (voice) من صفحة Voices في مستودع Piper:
#      https://github.com/OHF-Voice/piper1-gpl/blob/main/docs/VOICES.md
#      ملف .onnx ومعاه ملف .onnx.json في نفس الفولدر
# طريقة الاستخدام:
#   bash tts_piper.sh script.txt ar_JO-kareem-medium.onnx narration.wav
# حالة التمبلت: متجربش (Piper مش متثبت في البيئة اللي كتبت فيها القالب)
# ============================================================
set -euo pipefail

TEXT="${1:?الاستخدام: bash tts_piper.sh <نص.txt> <ملف الصوت.onnx> <خروج.wav>}"
VOICE="${2:?محتاج ملف الصوت .onnx}"
OUT="${3:-narration.wav}"

if [ ! -f "$VOICE" ]; then
  echo "ملف الصوت مش موجود: $VOICE" >&2
  exit 1
fi
if [ ! -f "${VOICE}.json" ]; then
  echo "ناقص ملف الإعدادات ${VOICE}.json (بيتنزل مع الصوت من نفس الصفحة)" >&2
  exit 1
fi

# النسخ الحديثة من Piper بتستخدم -m للموديل و -f لملف الخروج
# لو الأمر عندك مختلف، شوف docs/CLI.md في المستودع
python3 -m piper -m "$VOICE" -f "$OUT" < "$TEXT"

echo "خلص: $OUT"

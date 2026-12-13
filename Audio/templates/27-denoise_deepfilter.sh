#!/usr/bin/env bash
# ============================================================
# اسم الملف: denoise_deepfilter.sh
# بيعمل إيه: بيشيل ضوضاء الخلفية (مروحة، شارع، صدى الغرفة) من
#            تسجيل صوتي، ويسيب الكلام واضح.
# محتاج إيه:  pip install deepfilternet
# طريقة الاستخدام:
#   bash denoise_deepfilter.sh my_voice.wav
#   (بيطلع ملف my_voice_denoised.wav في نفس المجلد)
# حالة التمبلت: متجربش
# ============================================================
set -euo pipefail

IN="${1:?الاستخدام: bash denoise_deepfilter.sh <تسجيل.wav> [مجلد الخروج]}"
OUTDIR="${2:-.}"

if ! command -v deepFilter >/dev/null 2>&1; then
  echo "deepFilter مش متثبت. ثبته بالأمر: pip install deepfilternet" >&2
  exit 1
fi

deepFilter "$IN" -o "$OUTDIR"

echo "خلص. شوف الملف اللي اسمه بينتهي بـ _DeepFilterNet3.wav في: $OUTDIR"

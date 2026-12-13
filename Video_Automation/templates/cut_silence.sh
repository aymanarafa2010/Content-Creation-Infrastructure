#!/usr/bin/env bash
# ============================================================
# اسم الملف: cut_silence.sh
# بيعمل إيه: بيدخل على فيديو أو تسجيل صوتي ويقص الأجزاء اللي فيها
#            سكوت، فيطلع ملف متلزق من غير وقفات.
# محتاج إيه: auto-editor متثبت:  pip install auto-editor
# طريقة الاستخدام:
#   bash cut_silence.sh long_take.mp4 tight.mp4
# حالة التمبلت: متجربش (auto-editor مش متثبت في البيئة اللي كتبت فيها القالب)
# ============================================================
set -euo pipefail

IN="${1:?الاستخدام: bash cut_silence.sh <ملف الدخل> <ملف الخروج>}"
OUT="${2:-tight.mp4}"

if ! command -v auto-editor >/dev/null 2>&1; then
  echo "auto-editor مش متثبت. ثبته بالأمر: pip install auto-editor" >&2
  exit 1
fi

# --edit audio: يقص على أساس الصوت، و --margin يخلّي هامش بسيط قبل وبعد الكلام
auto-editor "$IN" --edit audio:threshold=-30dB --margin 0.2sec -o "$OUT"

echo "خلص: $OUT"

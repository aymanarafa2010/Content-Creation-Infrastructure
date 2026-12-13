#!/usr/bin/env bash
# ============================================================
# اسم الملف: burn_subtitles.sh
# بيعمل إيه: بيحرق ملف ترجمة (srt) على فيديو، يعني الترجمة بتطلع
#            جزء من الصورة نفسها، فبتظهر في أي مشغل وفي أي تطبيق
#            حتى لو المشغل مش بيدعم الترجمة.
# محتاج إيه:
#   1) ffmpeg مبني بـ libass (نسخة apt العادية فيها libass)
#   2) خط عربي متثبت:  sudo apt install fonts-noto-core
#   3) ملف ترجمة بصيغة srt
# طريقة الاستخدام:
#   bash burn_subtitles.sh in.mp4 subs.srt out.mp4
# ملاحظة: خلي ملف الترجمة في نفس مجلد الشغل، المسارات اللي فيها
#         رموز غريبة محتاجة هروب (escaping) في ffmpeg.
# حالة التمبلت: متجرب وشغال
# ============================================================
set -euo pipefail

VIDEO="${1:?الاستخدام: bash burn_subtitles.sh <فيديو> <ترجمة.srt> <خروج.mp4>}"
SUBS="${2:?محتاج ملف الترجمة}"
OUT="${3:-subtitled.mp4}"

HERE="$(cd "$(dirname "$0")" && pwd)"
CONFIG="$HERE/../config/pipeline.env"
if [ -f "$CONFIG" ]; then
  # shellcheck disable=SC1090
  source "$CONFIG"
fi
CRF="${CRF:-20}"

if [ ! -f "$SUBS" ]; then
  echo "ملف الترجمة مش موجود: $SUBS" >&2
  exit 1
fi

STYLE="FontName=Noto Sans Arabic,FontSize=18,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=2,Shadow=0,Alignment=2,MarginV=90"

ffmpeg -y -hide_banner -loglevel warning \
  -i "$VIDEO" \
  -vf "subtitles=${SUBS}:force_style='${STYLE}'" \
  -c:v libx264 -preset medium -crf "$CRF" -c:a copy \
  -movflags +faststart "$OUT"

echo "خلص: $OUT"

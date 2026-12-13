#!/usr/bin/env bash
# ============================================================
# اسم الملف: normalize_loudness.sh
# بيعمل إيه: بيظبط مستوى صوت التسجيل لمستوى مناسب للنشر،
#            بحيث الصوت ما يبقاش واطي في حتة وعالي في حتة.
# محتاج إيه: ffmpeg فقط:  sudo apt install ffmpeg
# طريقة الاستخدام:
#   bash normalize_loudness.sh in.wav out.wav
# حالة التمبلت: متجرب وشغال
# ============================================================
set -euo pipefail

IN="${1:?الاستخدام: bash normalize_loudness.sh <ملف الدخل> <ملف الخروج>}"
OUT="${2:-normalized.wav}"

HERE="$(cd "$(dirname "$0")" && pwd)"
CONFIG="$HERE/../../Video_Automation/config/pipeline.env"
if [ -f "$CONFIG" ]; then
  # shellcheck disable=SC1090
  source "$CONFIG"
fi
LOUDNESS_I="${LOUDNESS_I:--16}"
AUDIO_RATE="${AUDIO_RATE:-48000}"

ffmpeg -y -hide_banner -loglevel warning \
  -i "$IN" \
  -af "loudnorm=I=${LOUDNESS_I}:TP=-1.5:LRA=11" \
  -ar "$AUDIO_RATE" "$OUT"

echo "خلص: $OUT (المستوى المستهدف ${LOUDNESS_I} LUFS)"

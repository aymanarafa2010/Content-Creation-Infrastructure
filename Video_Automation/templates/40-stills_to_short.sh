#!/usr/bin/env bash
# ============================================================
# اسم الملف: stills_to_short.sh
# بيعمل إيه: بياخد مجلد فيه صور ثابتة + ملف صوت واحد، وبيعمل
#            فيديو رأسي (1080×1920) بيعرض الصور بالتساوي على طول
#            الصوت، ويطلع ملف mp4 جاهز.
# محتاج إيه:
#   1) ffmpeg و ffprobe متثبتين:  sudo apt install ffmpeg
#   2) مجلد فيه صور بصيغة jpg أو png
#   3) ملف صوت wav أو mp3
# طريقة الاستخدام:
#   bash stills_to_short.sh ./stills voice.wav out.mp4
# حالة التمبلت: متجرب وشغال
# ============================================================
set -euo pipefail

IMAGES_DIR="${1:?الاستخدام: bash stills_to_short.sh <مجلد الصور> <ملف الصوت> <ملف الخروج>}"
AUDIO="${2:?محتاج ملف الصوت}"
OUT="${3:-short.mp4}"

# نقرأ الإعدادات المشتركة لو موجودة
HERE="$(cd "$(dirname "$0")" && pwd)"
CONFIG="$HERE/../config/pipeline.env"
if [ -f "$CONFIG" ]; then
  # shellcheck disable=SC1090
  source "$CONFIG"
fi
WIDTH="${WIDTH:-1080}"
HEIGHT="${HEIGHT:-1920}"
FPS="${FPS:-30}"
CRF="${CRF:-20}"
PAD_COLOR="${PAD_COLOR:-black}"

# نجمع الصور مرتبة
mapfile -t IMAGES < <(find "$IMAGES_DIR" -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) | sort)
COUNT=${#IMAGES[@]}
if [ "$COUNT" -eq 0 ]; then
  echo "مفيش صور في المجلد: $IMAGES_DIR" >&2
  exit 1
fi

# مدة الصوت، ومدة كل صورة = مدة الصوت ÷ عدد الصور
DURATION=$(ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 "$AUDIO")
PER=$(python3 -c "print(round(float('$DURATION')/$COUNT, 3))")

LIST=$(mktemp /tmp/stills_list_XXXXXX.txt)
trap 'rm -f "$LIST"' EXIT
for img in "${IMAGES[@]}"; do
  printf "file '%s'\nduration %s\n" "$img" "$PER" >> "$LIST"
done
# آخر صورة بتتكرر عشان concat يحسب مدتها
printf "file '%s'\n" "${IMAGES[$((COUNT-1))]}" >> "$LIST"

echo "عدد الصور: $COUNT، مدة الصوت: $DURATION ثانية، كل صورة: $PER ثانية"

ffmpeg -y -hide_banner -loglevel warning \
  -f concat -safe 0 -i "$LIST" -i "$AUDIO" \
  -vf "scale=${WIDTH}:${HEIGHT}:force_original_aspect_ratio=decrease,pad=${WIDTH}:${HEIGHT}:(ow-iw)/2:(oh-ih)/2:color=${PAD_COLOR},fps=${FPS},format=yuv420p" \
  -c:v libx264 -preset medium -crf "$CRF" \
  -c:a aac -b:a 192k -ar "${AUDIO_RATE:-48000}" \
  -shortest -movflags +faststart "$OUT"

echo "خلص: $OUT"

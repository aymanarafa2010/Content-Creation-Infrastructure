#!/usr/bin/env bash
# ============================================================
# اسم الملف: prepare_stills.sh
# بيعمل إيه: بياخد مجلد صور بمقاسات مختلفة، ويطلعلك نسخة من كل
#            صورة بمقاس الفيديو الرأسي بالظبط، من غير ما يمدّ الصورة
#            أو يشوهها. الصورة بتتحط في النص وباقي المساحة لون.
# محتاج إيه: ffmpeg:  sudo apt install ffmpeg
# طريقة الاستخدام:
#   bash prepare_stills.sh ./images ./stills 1080 1920
# حالة التمبلت: متجرب وشغال
# ============================================================
set -euo pipefail

SRC="${1:?الاستخدام: bash prepare_stills.sh <مجلد الدخل> <مجلد الخروج> [عرض] [طول]}"
DST="${2:?محتاج مجلد الخروج}"
WIDTH="${3:-1080}"
HEIGHT="${4:-1920}"

mkdir -p "$DST"

shopt -s nullglob nocaseglob
FILES=("$SRC"/*.jpg "$SRC"/*.jpeg "$SRC"/*.png "$SRC"/*.webp)
if [ ${#FILES[@]} -eq 0 ]; then
  echo "مفيش صور في المجلد: $SRC" >&2
  exit 1
fi

for f in "${FILES[@]}"; do
  name="$(basename "${f%.*}").jpg"
  ffmpeg -y -hide_banner -loglevel error \
    -i "$f" \
    -vf "scale=${WIDTH}:${HEIGHT}:force_original_aspect_ratio=decrease,pad=${WIDTH}:${HEIGHT}:(ow-iw)/2:(oh-ih)/2:color=black,setsar=1" \
    -q:v 2 "$DST/$name"
  echo "تم: $name"
done

echo "خلص. الصور في: $DST"

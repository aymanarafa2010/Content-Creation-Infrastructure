# مجلد الصور (Visuals)

الصور والخلفيات وأغلفة الفيديو: توليد، شيل خلفية، وتظبيط مقاس.

## الأدوات

### ComfyUI
- بيعمل إيه: بيولّد صور بالذكاء الاصطناعي من وصف مكتوب، على جهازك ومن غير اشتراك. محتاج كارت شاشة قوي.
- الرخصة: GPL-3.0
- التثبيت: `git clone https://github.com/Comfy-Org/ComfyUI.git && cd ComfyUI && pip install -r requirements.txt`
- المستودع: https://github.com/Comfy-Org/ComfyUI

### rembg
- بيعمل إيه: بيشيل خلفية الصورة ويسيب العنصر لوحده بخلفية شفافة. بيشتغل على دفعة صور مرة واحدة.
- الرخصة: MIT
- التثبيت: `pip install "rembg[cpu,cli]"`
- المستودع: https://github.com/danielgatis/rembg

### Pillow
- بيعمل إيه: مكتبة تعديل صور في بايثون: قص، تكبير، كتابة نص على الصورة، تحويل صيغة.
- الرخصة: MIT-CMU
- التثبيت: `pip install pillow`
- المستودع: https://github.com/python-pillow/Pillow

### ImageMagick
- بيعمل إيه: أوامر سطر واحد لتعديل وتحويل دفعة صور مرة واحدة.
- الرخصة: ImageMagick License (متوافقة مع Apache-2.0)
- التثبيت: `sudo apt install imagemagick`
- المستودع: https://github.com/ImageMagick/ImageMagick

## القوالب في مجلد templates

| الملف | بيعمل إيه | الحالة |
|---|---|---|
| `prepare_stills.sh` | يظبط دفعة صور على مقاس 1080×1920 من غير تشويه، بـ ffmpeg | متجرب وشغال |
| `make_thumbnail.py` | يعمل صورة غلاف من صورة + عنوان مكتوب عليها، بـ Pillow | متجرب وشغال |
| `remove_background.py` | يشيل خلفية صور بالجملة، بـ rembg | متجربش |

`make_thumbnail.py` بيدور على خط عربي في الجهاز تلقائيًا (Noto Sans Arabic أو Amiri). لو ملقاش، بيكتب بخط افتراضي وممكن العربي يطلع مقطّع. ثبّت خط عربي لو حصل ده: `sudo apt install fonts-noto-core`.

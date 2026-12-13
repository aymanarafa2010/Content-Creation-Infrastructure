# مجلد أتمتة الفيديو (Video_Automation)

تجميع الفيديو: صور + صوت، حرق الترجمة، قص الصمت، وتصدير فيديو رأسي جاهز للنشر.

## الأدوات

### FFmpeg
- بيعمل إيه: الأساس اللي كل حاجة بتعتمد عليه. تحويل صيغ، قص، دمج صوت مع صورة، حرق ترجمة، تظبيط مقاس.
- الرخصة: LGPL-2.1 أو GPL-2.0 حسب طريقة البناء
- التثبيت: `sudo apt install ffmpeg`
- المستودع: https://github.com/FFmpeg/FFmpeg

### MoviePy
- بيعمل إيه: مونتاج فيديو بأوامر بايثون بدل الماوس، مناسب لما تعمل نفس الشغل على فيديوهات كتير.
- الرخصة: MIT
- التثبيت: `pip install moviepy`
- المستودع: https://github.com/Zulko/moviepy

### auto-editor
- بيعمل إيه: بيقص أجزاء الصمت من الفيديو لوحده، فيطلع فيديو متلزق من غير وقفات.
- الرخصة: Unlicense (ملك عام)
- التثبيت: `pip install auto-editor`
- المستودع: https://github.com/WyattBlue/auto-editor

### Subtitle Edit
- بيعمل إيه: برنامج لتصحيح ملفات الترجمة وتوقيتها وتحويل صيغها. سطح مكتب، بيتنزل من صفحة Releases.
- الرخصة: MIT
- التثبيت: نزّل من https://github.com/SubtitleEdit/subtitleedit/releases
- المستودع: https://github.com/SubtitleEdit/subtitleedit

### pysubs2
- بيعمل إيه: مكتبة بايثون لتعديل ملفات الترجمة بالكود: توقيت، ألوان، تحويل صيغ.
- الرخصة: MIT
- التثبيت: `pip install pysubs2`
- المستودع: https://github.com/tkarabela/pysubs2

## القوالب في مجلد templates

| الملف | بيعمل إيه | الحالة |
|---|---|---|
| `stills_to_short.sh` | يجمع صور ثابتة + ملف صوت ويعمل فيديو رأسي 1080×1920 | متجرب وشغال |
| `burn_subtitles.sh` | يحرق ملف ترجمة على فيديو ويطلع فيديو جديد | متجرب وشغال |
| `cut_silence.sh` | يقص الصمت من فيديو أو تسجيل بـ auto-editor | متجربش |
| `srt_shift_and_style.py` | يظبط توقيت الترجمة وشكلها بـ pysubs2 | متجربش |

## الإعدادات

`config/pipeline.env` فيه المقاس ومعدل الصوت ومستوى الصوت. القوالب بتقراه، فتعدّل في مكان واحد.

## ملاحظة عن الخط العربي في الترجمة

لما تحرق ترجمة عربية على فيديو، ffmpeg محتاج خط بيدعم العربي ومحرك تشكيل حروف. لو الحروف طلعت مقطّعة أو مقلوبة، ثبّت libass وحدد الخط في القالب:

```
sudo apt install libass9 fonts-noto-core
```

# مجلد الصوت (Audio)

كل حاجة ليها علاقة بالصوت: تحويل النص لكلام، تحويل الكلام لنص، تنضيف التسجيل، وظبط مستوى الصوت.

## الأدوات

### Piper
- بيعمل إيه: بيحوّل النص المكتوب لكلام مسموع بصوت طبيعي. سريع وبيشتغل على المعالج، وفيه أصوات عربية.
- الرخصة: GPL-3.0
- التثبيت: `pip install piper-tts`
- المستودع: https://github.com/OHF-Voice/piper1-gpl

### eSpeak NG
- بيعمل إيه: أبسط محوّل نص لكلام، صوته روبوتي بس خفيف وبيدعم العربي. مفيد للتجربة السريعة.
- الرخصة: GPL-3.0
- التثبيت: `sudo apt install espeak-ng`
- المستودع: https://github.com/espeak-ng/espeak-ng

### faster-whisper
- بيعمل إيه: بيحوّل التسجيل الصوتي لنص مكتوب، وبيطلع ملف ترجمة بتوقيت. أسرع نسخة من Whisper.
- الرخصة: MIT
- التثبيت: `pip install faster-whisper`
- المستودع: https://github.com/SYSTRAN/faster-whisper

### Whisper
- بيعمل إيه: نفس الشغل، النسخة الأصلية من OpenAI. بطيئة شوية بس مرجع معروف.
- الرخصة: MIT
- التثبيت: `pip install -U openai-whisper`
- المستودع: https://github.com/openai/whisper

### whisper.cpp
- بيعمل إيه: نفس Whisper بلغة C++، من غير بايثون، بيشتغل على أجهزة ضعيفة.
- الرخصة: MIT
- التثبيت: `git clone https://github.com/ggml-org/whisper.cpp && cd whisper.cpp && cmake -B build && cmake --build build -j --config Release`
- المستودع: https://github.com/ggml-org/whisper.cpp

### WhisperX
- بيعمل إيه: بيدي توقيت كل كلمة لوحدها، وده اللي بيخلي الترجمة تظهر مظبوطة مع الكلام.
- الرخصة: BSD-2-Clause
- التثبيت: `pip install whisperx`
- المستودع: https://github.com/m-bain/whisperX

### DeepFilterNet
- بيعمل إيه: بيشيل ضوضاء الخلفية من التسجيل (مروحة، شارع، صدى).
- الرخصة: MIT أو Apache-2.0 (مزدوجة)
- التثبيت: `pip install deepfilternet`
- المستودع: https://github.com/Rikorose/DeepFilterNet

### Audacity
- بيعمل إيه: برنامج مونتاج صوت بالماوس، للقص والتنضيف اليدوي.
- الرخصة: GPL-2.0 أو أحدث
- التثبيت: `sudo apt install audacity`
- المستودع: https://github.com/audacity/audacity

## القوالب في مجلد templates

| الملف | بيعمل إيه | الحالة |
|---|---|---|
| `normalize_loudness.sh` | يوازي مستوى الصوت لمستوى مناسب للنشر، بـ ffmpeg | متجرب وشغال |
| `tts_piper.sh` | يحوّل ملف نص لملف WAV بصوت Piper | متجربش |
| `transcribe_to_srt.py` | يطلع ملف ترجمة SRT من ملف صوت، بـ faster-whisper | متجربش |
| `denoise_deepfilter.sh` | يشيل ضوضاء الخلفية من تسجيل، بـ DeepFilterNet | متجربش |

الملف `tts_piper.sh` محتاج ملف صوت `.onnx` من صفحة Voices في مستودع Piper. الصوت العربي مثلًا اسمه بيبدأ بـ `ar_`.

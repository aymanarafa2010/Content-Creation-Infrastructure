# خط الإنتاج: من الفكرة للفيديو

الترتيب اللي بتشتغل بيه المراحل، والأمر اللي بتعمله في كل خطوة.

## المرحلة 1: الفكرة والبحث

قوالب البرومبت في `Scripts/templates` بتساعدك تطلع فكرة وموضوع.

```
# في الطرفية، بعد تثبيت Ollama
ollama run qwen2.5:7b
```

وبعدين تفتح `Scripts/templates/01_idea_to_brief.md` وتاخد النص وتحطه للموديل.

لو عايز بحث حقيقي على الإنترنت من غير تتبع، شغّل SearXNG (`docs/TOOLS.md`).

## المرحلة 2: السكريبت

1. تاخد البرومبت من `Scripts/templates/02_brief_to_script.md` وتحطه للموديل.
2. تحفظ الناتج في ملف اسمه `script.txt` في فولدر الشغل.
3. تتأكد من الطول:

```
python3 Scripts/templates/script_wordcount.py script.txt
```

هيقولك السكريبت كام كلمة، وكام ثانية هياخد لو الكلام بـ 150 كلمة في الدقيقة.

## المرحلة 3: الصوت

عندك طريقين:

**أ) صوت مسجّل بصوتك**: تسجّل، بعدها تنضّف:

```
bash Audio/templates/denoise_deepfilter.sh my_voice.wav
```

وبعدين توازي مستوى الصوت:

```
bash Audio/templates/normalize_loudness.sh my_voice_denoised.wav voice.wav
```

**ب) تحويل النص لصوت آلي**:

```
bash Audio/templates/tts_piper.sh script.txt voice.onnx narration.wav
```

وبعدها نفس أمر التوازي على `narration.wav`.

## المرحلة 4: الترجمة من الصوت

```
python3 Audio/templates/transcribe_to_srt.py voice.wav subtitles.srt --lang ar
```

الملف ده هو اللي هيتحرق على الفيديو في المرحلة الأخيرة.

## المرحلة 5: الصور

```
# تجهيز أي صور عندك بمقاس الفيديو الرأسي
bash Visuals/templates/prepare_stills.sh ./images ./stills 1080 1920

# شيل خلفية صورة (اختياري)
python3 Visuals/templates/remove_background.py ./images

# صورة غلاف بعنوان
python3 Visuals/templates/make_thumbnail.py cover.jpg "عنوان الفيديو" cover_out.jpg
```

لو عايز صور مولّدة، افتح ComfyUI في المتصفح واشتغل من واجهته، والناتج حطه في نفس فولدر الصور.

## المرحلة 6: تجميع الفيديو

```
bash Video_Automation/templates/stills_to_short.sh ./stills voice.wav out_nosubs.mp4
```

بعد كده تحرق الترجمة:

```
bash Video_Automation/templates/burn_subtitles.sh out_nosubs.mp4 subtitles.srt final.mp4
```

الملف `final.mp4` هو الفيديو النهائي، مقاسه 1080×1920.

## المرحلة 7 (اختيارية): قص الصمت من فيديو طويل

```
bash Video_Automation/templates/cut_silence.sh long_take.mp4 tight.mp4
```

## إعدادات مشتركة

المقاس والصوت والمعدلات كلها في `Video_Automation/config/pipeline.env`. عدّل فيه بدل ما تعدّل في كل قالب.

## ملاحظة

كل قالب بيقبل مسارات ملفات عادية. لو المسار فيه مسافة حطه بين علامتي تنصيص `"like this.mp4"`.

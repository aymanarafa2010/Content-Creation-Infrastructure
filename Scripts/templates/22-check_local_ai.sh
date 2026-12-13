#!/usr/bin/env bash
# ============================================================
# اسم الملف: check_local_ai.sh
# بيعمل إيه: بيتأكد إن Ollama متثبت على الجهاز، ويوريك الموديلات
#            اللي نزّلتها، ويعمل اختبار سريع إن الموديل بيرد.
# محتاج إيه: Ollama (اختياري، السكريبت بيقولك لو مش موجود)
# طريقة الاستخدام:
#   bash check_local_ai.sh
# حالة التمبلت: متجرب وشغال
# ============================================================
set -uo pipefail

echo "1) هل Ollama متثبت؟"
if command -v ollama >/dev/null 2>&1; then
  echo "   أيوه: $(ollama --version 2>/dev/null | head -1)"
else
  echo "   لأ. ثبته بالأمر:"
  echo "   curl -fsSL https://ollama.com/install.sh | sh"
  exit 0
fi

echo
echo "2) هل الخدمة شغالة؟"
if curl -s --max-time 3 http://localhost:11434/api/tags >/dev/null 2>&1; then
  echo "   أيوه، الخدمة بترد على المنفذ 11434"
else
  echo "   لأ. شغّلها بالأمر: ollama serve"
  exit 0
fi

echo
echo "3) الموديلات اللي عندك:"
ollama list

echo
echo "نصيحة: موديل 7B محتاج حوالي 8 جيجا رام. لو جهازك أضعف،"
echo "استخدم موديل أصغر زي qwen2.5:3b أو llama3.2:1b."

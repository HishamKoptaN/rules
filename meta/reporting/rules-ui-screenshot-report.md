---
name: rules-ui-screenshot-report
description: After implementing a UI change (card, page, screen or component), capture a screenshot of the changed part and reference the image in the conversation reply
metadata:
  type: feedback
---

# لقطة شاشة للتغييرات المرئية (UI Screenshot Report)

## القاعدة
بعد تنفيذ أي تغيير مرئي (كارت، صفحة، شاشة، أو مكوّن)، يلتقط الوكيل **لقطة شاشة للجزء الذي نفّذه** ويذكر الصورة داخل الرد في المحادثة.

## التنفيذ
- يستخدم أدوات التصفح/اللقطة المتاحة (مثلاً تشغيل Flutter web ثم التقاط الجزء المعدَّل) دون تعديل واجهة يدوياً؛ انظر [[rules-no-web-html-js]].
- تُحفظ الصورة في مجلد مؤقت (مثل `/tmp/opencode`) ولا تُضاف إلى الـ commit إلا بطلب صريح.
- يُذكر مسار الصورة أو الصورة نفسها في الرد مع وصف قصير لما يظهر.

## عند التعذّر
- إذا تعذّر تشغيل الواجهة أو التقاط اللقطة، يُذكر السبب باختصار ولا يُدعى أن الصورة موجودة.

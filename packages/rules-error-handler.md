---
name: rules-error-handler-package
description: Always consume our in-house error_handler package as a git dependency for error handling; never implement custom error types, guards or wrappers inside each project
metadata:
  type: feedback
---

# استخدام حزمة error_handler (No Custom Error Handling)

## القاعدة
كل معالجة أخطاء في أي مشروع تمر عبر حزمتنا الداخلية `error_handler` المستدعاة كمكتبة (git dependency)، ولا يُكتب كود مخصص للأخطاء داخل المشروع.

## المطلوب
- إضافة `error_handler` من `https://github.com/HishamKoptaN/error_handler.git` مع `ref: main` (أو commit hash مثبت).
- استخدام `ExecuteGuard<T>` كنوع إرجاع قياسي لكل عملية قد تفشل، مع `ErrorInfo` و`ErrorMapper` للتحويل والعرض.
- لا تُعرَّف أنواع أو غلافات أو معالجات مخصصة للأخطاء داخل الكود الجديد.
- لا يُستخدم `dartz` / `Either` أو بدائل مخصصة (انظر [[rules-packages]]).

## الصيانة
- أي تحسين في منطق الأخطاء يُضاف إلى مستودع الحزمة نفسها، ثم يُحدَّث `ref` أو الإصدار في المشاريع التي تستخدمها.

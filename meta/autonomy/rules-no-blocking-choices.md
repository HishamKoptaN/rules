---
name: rules-no-blocking-choices
description: Agents must not pause periodically to present choice lists; pick the best recommended action and proceed; the user reviews accept/reject only after everything is done; work must not block waiting for picks when the user is asleep or busy
metadata:
  type: feedback
---

# لا توقف لانتظار الاختيار — نفّذ الأفضل واعرض للمراجعة (No Blocking Choices)

## القاعدة
بدلاً من التوقف كل فترة وعرض قوائم اختيار تخص ما ينفذ تالياً، يختار الوكيل **الإجراء الأفضل الموصى به** وينفّذه، ويواصل العمل حتى الانتهاء من كل شيء.

## ثم تراجع أنت
- بعد الإنجاز، يقدّم الوكيل ملخص ما نُفّذ + النتيجة + التوصية الأفضل، **لك أنت تراجع وتقرر القبول أو الرفض**.
- إذا كنت نائماً أو مشغولاً، لا يُترك العمل متوقفاً بانتظار اختيارك من قوائم؛ الوكيل يعمل بالأفضل ويعرض النتيجة للمراجعة.

## الاستثناءات
يُسأل سؤال واحد مختصر ويُتوقف حتى الإجابة فقط عندما:
- عملية إتلافية أو غير قابلة للتراجع.
- عملية على فرع أو بيئة محمية خارج الصلاحيات المصرّح بها.
- بيانات أو صلاحيات ناقصة لا يمكن استنتاجها.
- طلب صريح منك بعرض الخيارات.

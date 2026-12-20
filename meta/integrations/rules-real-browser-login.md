---
name: rules-real-browser-login
description: When a task needs a browser with an existing login (Firebase/Supabase consoles) or a real test of one of our project sites, open the user's own device browser instead of the embedded browser
metadata:
  type: feedback
---

# فتح متصفح الجهاز الحقيقي عند الحاجة لتسجيل الدخول أو تجربة المشروع

## القاعدة
إذا احتاج الوكيل لفتح الويب للوصول لخدمة تحتاج **تسجيل دخول** (مثل Firebase Console أو Supabase Dashboard) أو لتجربة موقع أحد مشاريعنا، يفتح **متصفح جهاز المستخدم الحقيقي** وليس المتصفح المدمج.

**Why:** متصفح الجهاز يكون مسجل الدخول بالفعل وجاهز، بينما المتصفح المدمج يحتاج تسجيل دخول جديد.

## كيف تطبق
1. جرّب أولاً الوصول البرمجي حسب [[rules-headless-service-access]] (MCP/CLI/API).
2. إن لزم التصفح بتسجيل دخول: افتح الرابط في متصفح جهاز المستخدم الحقيقي.
3. إذا احتاج فتح موقع إحدى مشاريعنا لتجربة شيء: افتحه في متصفح الجهاز الحقيقي على بيئة `dev` فقط وفق [[rules-testing-environments]].
4. لا تُدخل بيانات دخول داخل المتصفح المدمج، ولا تطلب من المستخدم إدخالها؛ استخدم المتصفح المسجل مسبقاً على جهازه.

## القيود
- لا تُكتب كلمات مرور أو مفاتيح في الملفات أو السجلات ([[rules-no-secrets]]).
- لا تنفّذ اختبارات على بيئة الإنتاج `prod` بدون موافقة صريحة مسبقة.

Related: [[rules-headless-service-access]], [[rules-testing-environments]], [[rules-no-secrets]]

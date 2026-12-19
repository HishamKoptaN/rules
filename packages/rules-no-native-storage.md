---
name: rules-no-native-storage
description: Never use Firebase Storage or Supabase Storage for files without a direct explicit user order; use Cloudinary or an external host instead
metadata:
  type: feedback
---

# قاعدة تخزين الملفات

- **يُمنع استخدام Firebase Storage أو Supabase Storage لتخزين الصور أو الملفات أو الفيديوهات** إلا بأمر مباشر وصريح من المستخدم لهذا المشروع تحديدًا.
- السبب: المساحة المجانية محدودة، وتخزين الوسائط يستنزف الحصة بسرعة.
- الخيار المعتمد للوسائط: **Cloudinary** (أو مضيف خارجي موافق عليه) عبر طبقة التخزين الموجودة في المشروع.
- قواعد البيانات والمصادقة والـ realtime في Firebase/Supabase لا تتأثر بهذه القاعدة؛ القاعدة خاصة بتخزين الملفات فقط.
- لا تُضاف حقول أو جداول أو سياسات storage جديدة في Firebase/Supabase دون أمر مباشر.

Related: [[rules-backend-services]], [[rules-packages-add-ons]], [[rules-project-topology]]
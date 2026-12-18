---
name: rules-skeleton-loading
description: Use Skeleton loading placeholders instead of circular spinners for pages and lists
metadata:
  type: feedback
---

# قاعدة التحميل بـ Skeleton

- أي صفحة أو قائمة عناصر في حالة التحميل تستخدم **Skeleton** (مكتبة `skeletonizer` أو مكوّن Skeleton المعتمد في المشروع) بدل `CircularProgressIndicator`/دوائر التحميل.
- يطبق ذلك على: تحميل الصفحة لأول مرة، تحميل القوائم، بطاقات التفاصيل، والجداول.
- شكل الـ Skeleton يجب أن يطابق هيكل المحتوى الحقيقي تقريباً (نفس أماكن الصورة/العنوان/الأسطر) لتقليل قفزة التخطيط.
- الاستثناء الوحيد: عمليات قصيرة موضعية جداً (مثل زر حفظ قيد التنفيذ) يمكن أن تستخدم مؤشراً صغيراً مناسباً للحالة.

Related: [[rules-theming]], [[rules-components]], [[rules-responsive]]
---
name: rules-hosting-retention
description: Firebase Hosting keeps at most the last two releases per site so the storage quota never fills
metadata:
  type: feedback
---

# حد إصدارات Firebase Hosting (آخر نسختان فقط)

## القاعدة
- لكل موقع على Firebase Hosting يُحتفظ بآخر **نسختين** من الإصدارات فقط (`releases`)، وما قبلهما يُحذف دورياً.
- لا يُترك أي موقع بلا حد: الإصدارات تتراكم حتى تتخطى حصة التخزين، فيعود كل نشر بـ `429 RESOURCE_EXHAUSTED` ويتعطل CI والنشر.
- الاحتفاظ بنسختين يسمح بالرجوع السريع لنسخة واحدة سابقة دون استهلاك الحصة.

## كيف تُطبَّق
1. بعد كل نشر ناجح (أو بمهمة مجدولة)، اجلب الإصدارات عبر Firebase Hosting API:
   `GET /v1beta1/sites/{site}/releases` ثم احذف الأقدم من آخر نسختين:
   `DELETE /v1beta1/sites/{site}/releases/{releaseId}` ثم احذف الـ `versions` المرتبطة بها.
2. لا تحذف الإصدار الحالي (live) أبداً؛ ابدأ الحذف من الإصدار الثالث.
3. استخدم حساب خدمة أو توكن صالح للمشروع، وقيم الحصة الفارغة بتوثيق واضح بدل إسقاط الخطأ.
4. في CI أضف خطوة تنظيف مشروطة (أو workflow مجدول أسبوعياً) إن لم يكن الاحتفاظ التلقائي مفعّلاً في المشروع.
5. راجع قنوات preview (`channels`) أيضاً؛ إصداراتها تستهلك نفس الحصة، واحذف القنوات القديمة غير المستخدمة.

## التحقق
- `sites/{site}/releases` يعيد عدداً صغيراً ومستقراً بعد كل نشر.
- نشر تجريبي ينجح دون خطأ 429.

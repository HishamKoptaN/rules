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

## حدود الـ API (مهم)
- واجهة Firebase Hosting العامة لا توفر `releases.delete` (فقط get/list/create)، و`sites.versions.delete` يرفض النسخ المرتبطة بإصدار بـ `FAILED_PRECONDITION`.
- لذلك لا يمكن فرض الحد من CI عبر API؛ يتم ضبطه من Firebase Console: **Release storage settings** لكل قناة (live وpreview)، أو بالترقية إلى خطة Blaze.
- الحذف المجدول بعد الضبط قد يستغ��ق حتى 24 ساعة؛ لا تعتبر الحصة محررة قبل التحقق من عدد النسخ.
- القنوات القديمة يمكن حذفها برمجياً عبر `sites.channels.delete` لتحرير مساحتها.

## التحقق
- `sites/{site}/releases` يعيد عدداً صغيراً ومستقراً بعد كل نشر.
- نشر تجريبي ينجح دون خطأ 429.

---
name: rules-multi-platform-ci
description: Apps target Web, Android and iPhone; every project has two Firebase projects (dev + prod); pushes to base branches trigger a build via the ci_cd_pipeline repo
metadata:
  type: feedback
---

# المنصات المتعددة + Firebase dev/prod + بناء CI/CD (Multi-Platform CI)

## المنصات
- جميع التطبيقات تقريباً موجّهة لكل المنصات بشكل أساسي: **Web**، **Android**، **iPhone (iOS)**؛ الكود بـ Flutter/Dart وفق [[rules-no-web-html-js]].
- لا تُضاف منصة خارجها دون طلب؛ التحقق على كل منصة وفق المشروع.

## Firebase: بيئتان لكل مشروع
- لكل مشروع مشروعان على Firebase: `dev` و`prod` (بيئة تطوير وإنتاج)، بمعرّفات متفق عليها.
- الاختبارات على `dev` فقط وفق [[rules-testing-environments]]؛ العمل على الإنتاج يحتاج إذن صريح.
- الفروع والبيئات والروابط تُقرأ من manifest المشروع وفق [[rules-project-topology]].

## بناء CI/CD عند كل دفع على الفروع الأساسية
- مع كل push على الفروع الأساسية (`dev`/`prod` أو `main` حسب المستودع)، يُشغَّل سكريبت بناء يستدعي مستودع `ci_cd_pipeline` (`HishamKoptaN/ci_cd_pipeline`) لإجراء البناء.
- سير العمل يُعاد استخدامه من `ci_cd_pipeline` بدل تكرار الخطوات في كل مستودع، ويُبنى للمنصات الثلاثة (Web/Android/iOS).
- أي تعديل على سير البناء يُطبَّق في `ci_cd_pipeline` ويستفيد منه كل المشاريع.

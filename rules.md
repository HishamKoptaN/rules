---
name: rules
description: Index of the Flutter/Dart rulebook — grouped into folders by specialty (git, architecture, code-style, ui, packages, meta)
metadata:
  type: feedback
---

# Rulebook Index

لكل مجموعة قواعد مجلدها الخاص حسب الاختصاص. أضف أي قاعدة جديدة داخل المجلد المناسب، ولا تكسر بنية الصفحة المسطحة.

```
rules/
├── GEMINI.md                  # نقطة الدخول (تُحمّل تلقائياً)
├── rules.md                   # هذا الفهرس
├── git/                       # التحكم بالإصدارات وسير العمل
├── architecture/              # البنية، الطبقات، إدارة الحالة، تنظيم الملفات
├── code-style/                # صياغة Dart والتنسيق المعتمد على الـ Theme
├── ui/                        # التجاوب والتصميم والعناصر المرئية
├── packages/                  # الحزم والإصدارات وملف pubspec
├── projects/                  # طوبولوجيا المشاريع: استضافة وبيئات وروابط
├── laravel/                   # قواعد مشاريع Laravel (Modules/Features والتحقق)
└── meta/                      # سلوك الوكيل قبل وبعد المهام
    ├── design/                # طلب تصاميل Google Stitch عند الحاجة إلى تصميم
    ├── planning/              # بدء المهمة بخطة مع تأكيد
    └── testing/               # قواعد بيئة الاختبارات
```

## `git/` — Version Control
- [[git-workflow]] — فرع مستقل لكل مهمة: إنشاء، دفع، عودة إلى الفرع الأساسي.
- [[rules-branch-cleanup]] — حذف الفروع المحلية التي أصبحت `[gone]` أو مدمجة في الفرع الأساس، مع منع نهائي لحذف `dev` و`prod`.
- [[rules-branch-cleanup-advanced]] — خطوات متقدمة: حذف الفروع المدمجة، الـ alias للتنظيف، والهووكات التلقائية.
- [[rules-commit-file-limit]] — سقف 5 ملفات معدّلة لكل commit، والتقسيم إلى commits متتالية عند التجاوز.
- [[rules-git-granularity]] — حد 150 سطرًا للـ commit، و350–400 سطرًا للفرع/PR، والتقسيم التلقائي.
- [[rules-lint-before-push]] — تشغيل `scripts/lint-rules.sh` والتحقق من نجاحه قبل دفع أي فرع.
- [[rules-lint-before-push]] — تشغيل `scripts/lint-rules.sh` والتحقق من نجاحه قبل دفع أي فرع.
- [[rules-merge-into-dev]] — دمج فرع المهمة في dev أولاً لتمر الاختبارات، ثم حذفه محلياً وعن بُعد بعد الدمج.
- [[rules-no-secrets]] — منع تضمين مفاتيح API وكلمات المرور وملفات `.env` في أي commit.
- [[rules-no-secrets]] — منع تضمين مفاتيح API وكلمات المرور وملفات `.env` في أي commit.
- [[rules-pull-before-modify]] — قبل أي تعديل: سحب آخر نسخة من dev من origin لمنع التضارب، خاصة في worktrees المنفصلة.
- [[rules-pull-before-modify]] — قبل أي تعديل: سحب آخر نسخة من dev من origin لمنع التضارب، خاصة في worktrees المنفصلة.
- [[rules-pull-requests]] — طلبات السحب تُنشأ تلقائياً عند الدفع؛ لا خيار ولا إجراء محلي لها.
- [[rules-sync-repo-before-after]] — قبل وبعد كل مهمة: مزامنة المستودع محلياً مع origin، والشجرة المنفصلة مع أحدث تحديث في dev.
- [[rules-worktrees]] — إدارة worktrees المتعددة: إنشاء worktree منفصل لكل مهمة بدل تبديل الفروع.

## `architecture/` — Structure & State
- [[0001-parallel-worktrees]] — worktree وفرع مستقل لكل مهمة متوازية لتجنب التضارب.
- [[architecture]] — Clean Architecture (`data` / `domain` / `present` / `views`) و`ExecuteGuard<T>`.
- [[rules-action-buttons]] — تفعيل أزرار الإجراء عند وجود تغيير فعلي **و** صحة كل الحقول المطلوبة، مع المنطق في الـ Entity.
- [[rules-adr]] — توثيق القرارات المعمارية في سجل ADR مختصر قبل التنفيذ.
- [[rules-bloc]] — توجيهات `part` وإرسال الأحداث عبر GetIt.
- [[rules-file-structure]] — حد 100 سطر للملف وعتبة 4 ملفات لتقسيم المجلد.

## `code-style/` — Language & Styling
- [[rules-dart-syntax]] — block bodies إلزامية و dot shorthand.
- [[rules-dead-code-cleanup]] — حذف الكود غير المستخدم والـ imports غير الضرورية قبل الـ commit.
- [[rules-documentation-language]] — التوثيق والتعليقات بالعربية، ومعرّفات Dart/Flutter بالإنجليزية.
- [[rules-resource-cleanup]] — تنظيف controllers وsubscriptions عند حذف widget أو bloc.
- [[rules-theming]] — صفر ألوان أو أنماط نصية مكتوبة يدويًا؛ كل شيء من الـ Theme.

## `ui/` — Layout & Components
- [[rules-components]] — `CustomPhoneFormField` وأيقونات FontAwesome / Lucide فقط.
- [[rules-no-web-html-js]] — يُمنع بناء صفحات/أكواد بـ HTML/JS داخل `web/`؛ تُبنى بـ Flutter/Dart.
- [[rules-responsive]] — تصميم Mobile-first أولًا، ثم تكيف الويب/التابلت مع امتدادات ScreenUtil.

## `packages/` — Stack & Dependencies
- [[rules-backend-services]] — الخدمات الخلفية الحالية Firebase وSupabase؛ لا Laravel + MySQL لمشاريع جديدة.
- [[rules-error-handler-package]] — استخدام `error_handler` كمكتبة git لكل معالجة أخطاء، دون كود مخصص داخل المشاريع.
- [[rules-packages]] — حزم الـ Baseline، حزمك الداخلية، dev dependencies، والحزم الممنوعة.
- [[rules-packages-add-ons]] — dev dependencies، حزم الميزات، الحزم الممنوعة، وقواعد إضافة الحزم.

## `projects/` — Project Topology
- [[rules-hosting-retention]] — Firebase Hosting keeps at most the last two releases per site so the storage quota never fills
- [[rules-multi-platform-ci]] — كل المنصات (Web/Android/iPhone)، وFirebase dev/prod، وبناء CI/CD عبر `ci_cd_pipeline`.
- [[rules-project-topology]] — طوبولوجيا المشاريع: الاستضافة والبيئات والروابط ومخطط الـ manifest الذي يتبعه الوكلاء.
- [[rules-repository-split]] — كل منتج مقسّم إلى مستودعات منفصلة (client/dashboard/api/docs) بأسماء `<product>_<part>`.

## `laravel/` — Laravel Projects
- [[rules-feature-structure]] — بنية Features/Modules بطبقات Domain/Data/Present بدل البنية الافتراضية.
- [[rules-laravel-lint]] — التحقق بـ composer test وأدوات Boost MCP بدل tinker والسكربتات المؤقتة.
- [[rules-laravel-naming]] — تسمية الملفات داخل Features (Actions/DTOs/Requests/Resources/Strategies).

## `meta/` — Agent Behavior
- [[rules-autonomy-first]] — يختار الوكيل أفضل خيار وينفّذ مباشرة دون عرض اختيارات أو انتظار موافقة.
- [[rules-change-summary]] — ملخص مختصر للتغييرات مع كل commit وربطه بالـ PR.
- [[rules-change-summary]] — ملخص مختصر للتغييرات مع كل commit وربطه بالـ PR.
- [[rules-end-conversation-options]] — في نهاية المحادثة: خيارات مزامنة prod ← dev، دمج PRs، وتنظيف الفروع المدمجة محلياً وبعيداً.
- [[rules-git-status-report]] — في نهاية كل رد: استعراض الفروع المحلية والبعيدة وطلبات السحب المفتوحة.
- [[rules-git-status-report]] — في نهاية كل رد/محادثة: حالة المستودع (الفروع المحلية والبعيدة) وعدد طلبات السحب المفتوحة.
- [[rules-google-stitch-design]] — طلب تصاميل من Google Stitch عند الحاجة إلى تصميم؛ معظم المشاريع لدينا لديها مشروع Stitch باسم مطابق تقريبًا.
- [[rules-google-stitch-design]] — طلب تصاميل من Google Stitch عند الحاجة إلى تصميم؛ معظم المشاريع لدينا لديها مشروع Stitch باسم مطابق تقريبًا.
- [[rules-headless-service-access]] — الوصول البرمجي (MCP/API/CLI) لخدمات مثل Firebase وGoogle Console وShorebird بدل التصفح.
- [[rules-headless-service-access]] — الوصول البرمجي (MCP/API/CLI) لخدمات مثل Firebase وGoogle Console وShorebird بدل التصفح.
- [[rules-hitl-automation]] — أوتوميشنز تفاعلية: دورة جديدة لكل تشغيل، قائمة واحدة نشطة وانتظار الاختيار، ثم تنفيذ محمي بالكود.
- [[rules-hitl-suggestion-prompt]] — الملف المشترك الذي يقرأه كل أوتوميشن: افحص المشروع واقترح تطويرات فنية ووظيفية ومنطقية.
- [[rules-min-test-coverage]] — قياس تغطية الاختبارات وحد أدنى 80% قبل إعلان اكتمال المهمة.
- [[rules-no-blocking-choices]] — لا توقف لانتظار الاختيار؛ نفّذ الأفضل الموصى به، وعند الانتهاء مراجعتك للقبول أو الرفض.
- [[rules-non-production-mode]] — وجود `.agent-non-production` يعني عمل الوكيل بشكل طبيعي ودمج الفروع في dev دون PR.
- [[rules-non-production-mode]] — وجود `.agent-non-production` يعني عمل الوكيل بشكل طبيعي ودمج الفروع في dev دون PR.
- [[rules-post-task-review]] — مراجعة المشروع بعد كل مهمة (flutter analyze) وإصلاح الأخطاء.
- [[rules-prod-invisible]] — اعتبار `prod` غير مرئي لأي وكيل؛ لا دمج ولا دفع إلا بأمر مباشر وصريح من المستخدم، ولا تعديل ولا استعادة ولا ذكر.
- [[rules-rate-limits]] — التعامل التلقائي مع حدود المعدل (Rate Limits) وأخطاء 429.
- [[rules-task-planning]] — بدء المهمة بخطة مكونة من 2–4 خطوات ذرية، مع تأكيد المستخدم قبل التنفيذ.
- [[rules-test-all-parts]] — إضافة اختبارات منطقية (unit، bloc، repository، widget، integration) لجميع أجزاء المشروع وطبقاته.
- [[rules-testing-environments]] — كل الاختبارات والتجارب على بيئة `dev` فقط، ومنع أي اختبار على بيئة الإنتاج.
- [[rules-ui-screenshot-report]] — بعد أي تغيير مرئي: لقطة شاشة للجزء المنفَّذ وذكر الصورة داخل الرد.
- [[suggestions]] — اقتراحات تفاعلية متعددة الاختيار (`multiple: true`): تُنفَّذ كل الخيارات المختارة معاً بعد الموافقة، واقتراحات ما قبل التنفيذ تُختار ثم يُوافق عليها قبل التنفيذ.

## قواعد إضافة ملف جديد
1. ضعه في المجلد الذي يطابق اختصاصه، وإن لم يوجد مجلد مناسب أنشئ واحدًا باسم واضح.
2. حدّث هذا الفهرس وقسم المجلد المقابل في `GEMINI.md` في نفس الـ commit.
3. لا تتجاوز 4 ملفات في المجلد الواحد؛ قسّمه إلى مجلدات فرعية عند التجاوز.

Related: [[git-workflow]], [[architecture]], [[rules-packages]]

# فهرس مراحل العمل (Rules Lifecycle)

تصنيف جانبي لكل قاعدة حسب **وقت تطبيقها**: البداية، أثناء العمل، النهاية. هذا ملف فهرس فقط ولا ينقل القواعد من مجلداتها التخصصية؛ نفس القاعدة قد تظهر في أكثر من مرحلة.

> القواعد الدائمة (تنطبق في كل المراحل): [[rules-prod-invisible]]، [[rules-autonomy-first]]، [[suggestions]]، [[rules-rate-limits]]، [[rules-auto-session-title]].

## 1) البداية (قبل التنفيذ)

- [[rules-task-planning]] — خطة 2–4 خطوات ذرية قبل البدء.
- [[rules-pull-before-modify]] — سحب آخر `dev` من origin قبل أي تعديل.
- [[rules-sync-repo-before-after]] — مزامنة المستودع مع origin قبل المهمة.
- [[git-workflow]] / [[rules-worktrees]] / [[0001-parallel-worktrees]] — فرع وworktree مستقلان لكل مهمة.
- [[rules-adr]] — تسجيل قرار معماري عند الحاجة.
- [[rules-google-stitch-design]] — طلب تصميم من Stitch عند الحاجة إلى تصميم.
- [[rules-project-topology]] / [[rules-repository-split]] — قراءة طوبولوجيا المشروع وتقسيم مستودعاته.
- [[rules-packages]] / [[rules-packages-add-ons]] — اختيار الحزم المسموحة.
- [[rules-testing-environments]] — تحديد بيئة `dev` للاختبار.
- [[rules-no-secrets]] — ضبط ما لا يدخل أي commit مسبقاً.

## 2) أثناء العمل (التنفيذ)

- [[architecture]] / [[rules-bloc]] / [[rules-file-structure]] / [[rules-action-buttons]] — بنية الكود وإدارة الحالة.
- [[rules-dart-syntax]] / [[rules-theming]] / [[rules-documentation-language]] — صياغة Dart والـ Theme والتوثيق.
- [[rules-responsive]] / [[rules-components]] / [[rules-no-web-html-js]] — الواجهات.
- [[rules-no-native-storage]] / [[rules-error-handler-package]] — معالجة الأخطاء عبر الحزمة.
- [[rules-feature-structure]] / [[rules-laravel-naming]] / [[rules-laravel-lint]] — مشاريع Laravel.
- [[rules-test-all-parts]] / [[rules-min-test-coverage]] — الاختبارات أثناء البناء.
- [[rules-headless-service-access]] / [[rules-hitl-automation]] / [[rules-hitl-suggestion-prompt]] / [[rules-automation-coverage]] — الوصول للخدمات والأتمتة، والتأكد أن لكل مشروع أوتوميشن.
- [[rules-git-granularity]] / [[rules-commit-file-limit]] / [[rules-lint-before-push]] / [[rules-no-secrets]] — الالتزامات الصغيرة المتحققة.
- [[rules-change-summary]] — ملخص التغييرات مع كل commit.

## 3) النهاية (بعد إنجاز العمل)

- [[rules-post-task-review]] — مراجعة المشروع وإصلاح الأخطاء.
- [[rules-min-test-coverage]] — التأكد من التغطية قبل إعلان الاكتمال.
- [[rules-dead-code-cleanup]] / [[rules-resource-cleanup]] — تنظيف الكود والموارد.
- [[rules-change-summary]] — الملخص النهائي وربطه بالـ PR.
- [[rules-git-status-report]] — جدول حالة المستودع الختامي.
- [[rules-arabic-response-formatting]] — تنسيق الردود العربية بلا خلط اتجاهات.
- [[rules-end-conversation-options]] — خيارات مزامنة prod ← dev، دمج PRs، وتنظيف الفروع.
- [[rules-merge-into-dev]] / [[rules-pull-requests]] / [[rules-non-production-mode]] — مسار الدمج وطلبات السحب.
- [[rules-branch-cleanup]] / [[rules-branch-cleanup-advanced]] — تنظيف الفروع المدمجة و`[gone]`.
- [[rules-sync-repo-before-after]] — مزامنة ما بعد المهمة.

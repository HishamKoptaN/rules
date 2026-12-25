# Git Granularity & Pull Request Size Rules

هذه القواعد ملزمة لجميع الوكلاء البرمجيين (AI Agents) عند تنفيذ أي مهام تطويرية، لضمان جودة الكود، سرعة وسهولة المراجعة البشرية، واستقرار فروع العمل.

---

## 1. تقسيم المهام الذري (Atomic Decomposition)
- **حد أسطر الـ Commit الواحد (Max 150 Lines):**
  - يُحظر تجاوز **150 سطراً معدلاً** في الـ Commit الواحد (مجموع أسطر الإضافة والحذف `+ / -`).
  - **الاستثناء:** الملفات المولدة تلقائياً (مثل `*.g.dart` و`*.freezed.dart` وملفات الـ mocks).
- **التفكيك المسبق للمهام الكبيرة (Pre-Decomposition):**
  - عند استلام مهمة كبيرة أو معقدة، يجب تفكيكها مسبقاً إلى خطوات منطقية صغيرة ومستقلة معمارياً:
    1. **Models / Entities** (طبقة النماذج والكيانات)
    2. **DataSources / Repositories** (طبقة مصادر البيانات والمستودعات)
    3. **Logic / State Management** (منطق الأعمال وإدارة الحالة مثل BLoC / Cubit)
    4. **UI / Views / Widgets** (واجهات المستخدم والعناصر المرئية)
- **الالتزام النظيف والمفحوص (Clean & Verified Commits):**
  - عمل Commit مستقل ونظيف لكل خطوة بعد التأكد التام من خلوها من أي أخطاء بناء أو تحليل ثابت (`dart analyze` / Lint / Compile).
  - يُمنع دمج طبقات معمارية غير مترابطة في commit واحد أو عمل commit لكود يحتوي أخطاء.

---

## 2. حد حجم الفرع وطلب السحب (Branch & Pull Request Size Limit)
- **سقف التعديلات (350–400 Lines Max):**
  - ألا يتجاوز إجمالي التعديلات في أي فرع جديد (`Branch`) أو طلب سحب (`Pull Request`) حاجز **350–400 سطر كحد أقصى**.
- **الهدف من الحد:**
  - تمكين المراجع البشري من قراءة وفحص التعديلات بدقة وسرعة وبدون تشتت أو إجهاد ذهني (Cognitive Overload).

---

## 3. التقسيم التلقائي للميزات الكبيرة (Large Features Auto-Splitting)
إذا تطلبت المهمة تعديلات تتجاوز حاجز الـ 400 سطر، يُلزم الوكيل باتباع إحدى الآليتين التاليتين تلقائياً:
1. **الفروع الفرعية المتسلسلة (Sequential Sub-branches):**
   - تقسيم الميزة إلى عدة فروع فرعية متسلسلة ومرتبطة (مثل: `feature/<name>-part1-models` ثم `feature/<name>-part2-repository` ثم `feature/<name>-part3-ui`).
   - دفع كل فرع فرعي إلى Remote؛ طلب السحب يُنشأ تلقائياً عند الدفع، ولا يُنفَّذ أي إجراء محلي خاص به.
2. **التوقف عند نقاط التفتيش المعمارية (Layer Checkpoint & Summary):**
   - التوقف الإلزامي بعد إتمام كل طبقة معمارية رئيسية.
   - تقديم ملخص مختصر ودقيق للتغييرات المنجزة (Summary of Changes) والتحقق من سلامتها مع المستخدم قبل الانتقال للجزء التالي.

---

## 4. رسائل الالتزام القياسية (Conventional Commits)
- **الصيغة الدقيقة:**
  - استخدام صيغة Conventional Commits الواضحة والمختصرة:
    - `feat(<scope>): ...` للميزات الجديدة.
    - `fix(<scope>): ...` للإصلاحات.
    - `refactor(<scope>): ...` لإعادة الهيكلة والتنظيم.
    - `test(<scope>): ...`، `chore(<scope>): ...`.
- **التحديد الدقيق:**
  - توضيح المكون أو الطبقة الدقيقة التي شملها التعديل (مثال: `feat(complaints): add complaint entity and model` بدلاً من `feat: update`).

---

# General Workspace Rulebook Index

Each rule group lives in its own folder by specialty.

> Rules classified by work phase (start / during / end): see `lifecycle.md`.

## `git/` — Version Control
@[Branch Cleanup Advanced](git/branch-cleanup/rules-branch-cleanup-advanced.md)
@[Branch Cleanup](git/branch-cleanup/rules-branch-cleanup.md)
@[Commit File Limit Rule](git/commit-limits/rules-commit-file-limit.md)
@[Git Workflow](git/git-workflow.md)
@[Merge Into Dev Rule](git/merge-flow/rules-merge-into-dev.md)
@[Lint Before Push Rule](git/quality/rules-lint-before-push.md)
@[Git Granularity & PR Size](git/rules-git-granularity.md)
@[Pull Before Modify](git/rules-pull-before-modify.md)
@[Pull Requests Auto-Created](git/rules-pull-requests.md)
@[No Secrets Rule](git/security/rules-no-secrets.md)
@[Sync Repo Before & After](git/sync/rules-sync-repo-before-after.md)
@[Worktree Rules](git/worktrees/rules-worktrees.md)

## `architecture/` — Structure & State
@[Parallel Worktrees ADR](architecture/adr/0001-parallel-worktrees.md)
@[Architecture Decision Records](architecture/adr/rules-adr.md)
@[Architecture & Feature Conventions](architecture/architecture.md)
@[Action Button Rules](architecture/rules-action-buttons.md)
@[BLoC Rules](architecture/rules-bloc.md)
@[File Structure Rules](architecture/rules-file-structure.md)

## `code-style/` — Language & Styling
@[Resource Cleanup Rule](code-style/resources/rules-resource-cleanup.md)
@[Dart Syntax Rules](code-style/rules-dart-syntax.md)
@[Dead Code Cleanup Rules](code-style/rules-dead-code-cleanup.md)
@[Documentation Language Rule](code-style/rules-documentation-language.md)
@[Theme-Driven Styling Rules](code-style/rules-theming.md)

## `ui/` — Layout & Components
@[Component Rules](ui/rules-components.md)
@[No Web HTML/JS (Flutter-Dart Only)](ui/rules-no-web-html-js.md)
@[Skeleton Loading Rule](ui/rules-skeleton-loading.md)
@[Responsive Design Rules (Mobile-First)](ui/rules-responsive.md)

## `packages/` — Stack & Dependencies
@[No Native Storage Rule](packages/storage/rules-no-native-storage.md)
@[Backend Services Rule](packages/rules-backend-services.md)
@[Error Handler Package Rule](packages/rules-error-handler.md)
@[Packages Add-Ons](packages/rules-packages-add-ons.md)

## `projects/` — Project Topology
@[Stack Packages & pubspec Baseline](packages/rules-packages.md)
@[rules-hosting-retention](projects/rules-hosting-retention.md)
@[Multi-Platform CI Rule](projects/rules-multi-platform-ci.md)
@[Project Topology Rules](projects/rules-project-topology.md)
@[Repository Split Rule](projects/rules-repository-split.md)

## `laravel/` — Laravel Projects
@[Laravel Feature Structure](laravel/rules-feature-structure.md)
@[Laravel Lint & Verification Rules](laravel/rules-lint-and-verification.md)
@[Laravel Naming Rules](laravel/rules-naming.md)

## `meta/` — Agent Behavior
@[HITL Suggestion Prompt](meta/automation/prompts/hitl-suggestion-prompt.md)
@[HITL Automation Rule](meta/automation/rules-hitl-automation.md)
@[Automation Coverage Rule](meta/automation/rules-automation-coverage.md)
@[Autonomy First Rule](meta/autonomy/rules-autonomy-first.md)
@[No Blocking Choices Rule](meta/autonomy/rules-no-blocking-choices.md)
@[Google Stitch Design Rule](meta/design/rules-google-stitch-design.md)
@[Non-Production Mode Rule](meta/flags/rules-non-production-mode.md)
@[Headless Service Access Rule](meta/integrations/rules-headless-service-access.md)
@[Real Browser Login Rule](meta/integrations/rules-real-browser-login.md)
@[Task Planning Rule](meta/planning/rules-task-planning.md)
@[End-of-Conversation Options Rule](meta/reporting/rules-end-conversation-options.md)
@[Auto Session Title Rule](meta/sessions/rules-auto-session-title.md)
@[Git Status Report Rule](meta/reporting/rules-git-status-report.md)
@[Arabic Response Formatting Rule](meta/reporting/rules-arabic-response-formatting.md)
@[UI Screenshot Report Rule](meta/reporting/rules-ui-screenshot-report.md)
@[Post-Task Project Review](meta/rules-post-task-review.md)
@[Prod Branch Invisible](meta/rules-prod-invisible.md)
@[Rate Limits & Auto-Retry](meta/rules-rate-limits.md)
@[Suggestions & Approval Flow (multi-select + batch execute)](meta/suggestions.md)
@[Change Summary Rule](meta/summary/rules-change-summary.md)
@[Minimum Test Coverage Rule](meta/testing/rules-min-test-coverage.md)
@[Test All Parts Rule](meta/testing/rules-test-all-parts.md)
@[Testing Environment Rule](meta/testing/rules-testing-environments.md)

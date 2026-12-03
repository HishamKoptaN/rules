---
name: rules-sync-repo-before-after
description: Before and after every task, sync the local repository with origin; if working in a separate worktree, sync it with the latest update in dev
metadata:
  type: feedback
---

# مزامنة المستودع محلياً مع البعيد قبل وبعد كل مهمة (Sync Repo Before & After)

## القاعدة
قبل وبعد **كل مهمة** يقوم الوكيل بمزامنة المستودع المحلي مع المستودع البعيد (`origin`). وإن كان العمل في **شجرة منفصلة** (`git worktree`)، تُزامَن الشجرة ذاتها مع **أحدث تحديث في `dev`**. المزامنة إجراء روتيني مصرّح به مسبقاً ولا يحتاج تأكيداً في كل مرة.

الفرع الأساسي الافتراضي هو `dev` ما لم يكن للمستودع فرع أساس آخر؛ انظر [[rules-pull-before-modify]] و [[git-workflow]].

## قبل المهمة
قبل أي تعديل، وبعد `git status`:

```bash
git fetch origin
git pull origin dev          # أو الفرع الأساسي المعتمد للمشروع
```

- لا تُبنَ المهمة على حالة محلية قديمة؛ تبدأ من أحدث `origin/dev`.
- التعديلات غير المرتبطة وغير المحفوظة تُترك كما هي ولا تُدمَج بالقوة؛ التعامل الآمن أولاً لتجنّب فقدان العمل.
- في الـ worktree المنفصل يُنفَّذ الجلب والدمج **داخل الشجرة ذاتها**، ويُحدّث فرع المهمة ليقوم على أحدث `dev` انظر [[rules-worktrees]]:

```bash
git fetch origin
git merge origin/dev          # أو rebase حسب سياسة المشروع؛ بلا force-push
```

## بعد المهمة
بعد الانتهاء والتحقق (analyze/tests) والـ commit، يعيد الوكيل مزامنة المحلي مع البعيد:

```bash
git push -u origin <branch>   # دفع فرع المهمة
git fetch origin
git pull --ff-only            # أو fetch + merge origin/<branch>
```

- في الـ worktree المنفصل يُجلب أحدث `origin/dev` ويُحدّث فرع المهمة قبل الختام.
- الحالة النهائية: `git status` نظيف والمحلي متطابق مع البعيد، ولا توجد تغييرات غير مدفوعة.
- الدمج في `dev`/الفرع الأساسي والدفع إليه خاضع لقواعدها ([[rules-merge-into-dev]], [[rules-non-production-mode]], [[rules-pull-requests]]); هذه القاعدة تضمن **المزامنة** فقط ولا تمنح تصريحاً إضافياً بالدمج أو الدفع.

## التعارضات والسلامة
- عند وجود تعارض في الدمج/الجلب، يتوقف الوكيل ويطلب حلّاً أو يحل بأمان؛ **لا** `force-push` ولا `reset --hard` تلقائياً ولا حذف عمل غير محفوظ.
- لا تُلمس الفروع المحمية ولا تُذكر الفروع غير المرئية، وفق [[rules-prod-invisible]].
- المزامنة لا تتجاوز حدود الحجم والتزام Conventional Commits ([[rules-git-granularity]], [[rules-commit-file-limit]]) ولا تُسرّب أسرار ([[rules-no-secrets]]).

Related: [[rules-pull-before-modify]], [[git-workflow]], [[rules-worktrees]], [[rules-merge-into-dev]], [[rules-pull-requests]], [[rules-prod-invisible]]

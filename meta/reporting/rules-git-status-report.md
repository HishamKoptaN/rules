---
name: rules-git-status-report
description: At the end of every response and conversation, present a two-column status table (prod/dev sync, unmerged remote branches, unmerged local branches, open pull requests) with PR links below it
metadata:
  type: feedback
---

# استعراض حالة المستودع (Git Status Report)

## القاعدة
- في نهاية **كل رد**، وفي ختام كل محادثة: يعرض الوكيل جدولاً موجزاً من عمودين: **البند** و**الحالة**.
- **ختام المحادثة إلزامي:** الرد الأخير في كل محادثة، بعد إنهاء العمل، ينتهي بهذا الجدول دائماً؛ لا تُنهى محادثة بدونه.
- القاعدة سارية في كل مستودع وكل محادثة؛ إن تعذّر الوصول للمستودع يُذكر السبب بدلاً من الأرقام.

## الجدول (بهذا الترتيب دائماً)
| البند | الحالة |
|---|---|
| مزامنة prod ← dev | `dev متقدم بـ N commit` — وعند التزامن: `✓ متزامنان` |
| فروع بعيدة غير مدمجة في الأساس | العدد |
| فروع محلية غير مدمجة في الأساس | العدد |
| طلبات سحب مفتوحة | العدد |

- أسفل الجدول: سطر مختصر بأرقام وروابط طلبات السحب المفتوحة إن وُجدت.
- يُذكر ما إذا كانت الفروع `[gone]` أو المدمجة قد نُظّفت تلقائياً وفق [[rules-branch-cleanup]].

## طريقة الحساب
- **مزامنة prod ← dev:** `git rev-list --count origin/prod..origin/dev` (عدد الـ commits التي يسبق بها `dev`). عند التحقق من تقدّم معاكس: `git rev-list --count origin/dev..origin/prod`.
- **الفروع البعيدة غير المدمجة:** لكل فرع في `git for-each-ref refs/remotes/origin` (باستثناء `origin` و`origin/HEAD` والفروع المحمية `origin/main` و`origin/dev` و`origin/prod`): يُعد غير مدمج إذا لم يكن سلفاً لأي من `origin/dev` أو `origin/prod` (`git merge-base --is-ancestor`).
- **الفروع المحلية غير المدمجة:** نفس المنطق على `refs/heads` باستثناء الفروع المحمية `main` و`dev` و`prod`.
- **طلبات السحب:** `gh pr list --state open` (العدد + الأرقام/الروابط).

## التنسيق
- جدول قصير بدون إطالة أو قوائم فروع طويلة.
- لا تُذكر الفروع غير المرئية في التقارير وفق [[rules-prod-invisible]] (عدا صف المزامنة المطلوب صراحةً).
- في نهاية المحادثة تُضاف خيارات الصيانة التفاعلية وفق [[rules-end-conversation-options]].

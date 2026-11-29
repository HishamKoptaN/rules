---
name: rules-git-status-report
description: At the end of every response and conversation, present a concise review of local branches, remote branches and open pull requests
metadata:
  type: feedback
---

# استعراض الفروع وطلبات السحب (Git Status Report)

## القاعدة
في نهاية **كل رد** وفي ختام كل محادثة، يعرض الوكيل ملخصاً موجزاً وحديثاً لحالة المستودع.

## المطلوب عرضه
1. **الفروع المحلية:** `git branch -vv` (الاسم، آخر commit، حالة التتبع).
2. **الفروع البعيدة:** `git branch -r` (مع استبعاد الفروع غير المرئية من القوائم).
3. **طلبات السحب المفتوحة:** `gh pr list --state open` (الرقم، الفرع، الرابط).

## التنسيق
- جدول أو قائمة قصيرة بدون إطالة.
- يُذكر ما إذا كانت الفروع التي أصبحت `[gone]` أو المدمجة قد نُظّفت تلقائياً وفق [[rules-branch-cleanup]].
- لا يُعرض خيار تنظيف الفروع أو دمجها؛ ينفّذ الوكيل ما يلزم تلقائياً وفق القواعد.
- لا تُذكر الفروع غير المرئية في التقارير وفق [[rules-prod-invisible]].

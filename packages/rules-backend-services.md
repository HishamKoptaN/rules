---
name: rules-backend-services
description: Currently new backends use Firebase or Supabase services; don't scaffold or propose Laravel + MySQL unless explicitly requested or required by an existing project
metadata:
  type: feedback
---

# خدمات الباكند الحالية: Firebase وSupabase (لا Laravel + MySQL)

## القاعدة
في الفترة الحالية، مشاريع الباكند الجديدة تعتمد على **Firebase** أو **Supabase**؛ لا يُقترح ولا يُبنى backend جديد بـ **Laravel + MySQL**.

## الخيارات
- **Firebase:** Auth، Firestore، Hosting، Messaging، Crashlytics...
- **Supabase:** Postgres + Auth + Storage + Realtime...
- يُختار Firebase أو Supabase بحسب الحاجة، وليس Laravel + MySQL كخيار أول.

## الاستثناءات
- المشاريع القائمة التي تعمل بـ Laravel + MySQL لا تُعاد كتابتها، وتُتبع قواعد `laravel/` داخلها.
- Laravel + MySQL يُستخدم فقط بطلب صريح من المستخدم أو عند خصوصية تستلزمها.

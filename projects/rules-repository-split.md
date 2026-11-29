---
name: rules-repository-split
description: Each product is split into separate GitHub repositories per part (client app, dashboard, backend API, docs), discovered from the user's GitHub account, with consistent naming
metadata:
  type: feedback
---

# تقسيم المنتج إلى مستودعات منفصلة (Repository Split)

## القاعدة
لا يُبنى المنتج كحزمة واحدة. كل جزء منه له مستودع GitHub مستقل:
- **تطبيق المستخدمين (client):** `<product>` أو `<product>_flutter`.
- **الداشبورد:** `<product>_dash` أو `<product>_dashboard`.
- **الباكند:** `<product>_api` (Laravel غالباً).
- **أجزاء إضافية:** `<product>_docs`، `<product>_website`، `<product>_waiting_site` عند الحاجة.
- **الحزم المشتركة:** مستودعات مستقلة (`error_handler`، `form_inputs`، `storage_utils`، `auth`...).

## أمثلة من حساب المستخدم
- `green-souq` + `greensoouq_dash` + `green_souq_api`
- `elzefir` + `elzefir_dash` + `elzefir_api`
- `muein_dash` + `muein_api` + `muein_docs` + `muein_orders`
- `aquan_flutter` + `aquan_dashboard` + `aquan_api`

## سلوك الوكيل
- قبل العمل على منتج، يكتشف المستودعات المرتبطة من حساب GitHub للمستخدم (`gh repo list HishamKoptaN`) ولا يفترض أن الكود في مستودع واحد.
- كل مستودع له فروع وPRs وقواعد مستقلة؛ التغيير الذي يمس أكثر من جزء يُطبَّق في مستودعاته الخاصة.
- الروابط والبيئات لكل جزء تُقرأ من الـ manifest الخاص به وفق [[rules-project-topology]].

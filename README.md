# برنامج الميزانية الشخصية
حقوق فكرية بشير شراح 2026

تطبيق ويب يعمل كبرنامج مستقل (PWA): الكود على GitHub، والموقع على GitHub Pages، وقاعدة البيانات PostgreSQL على Supabase.
كل مستخدم لا يرى إلا بياناته (Row Level Security).

## الإعداد (مرة واحدة)
1. **قاعدة البيانات:** أنشئ مشروعاً مجانياً في supabase.com ثم SQL Editor ← الصق محتوى `schema.sql` ← Run.
2. **المفاتيح:** Project Settings ← API ← انسخ Project URL و anon public key إلى `config.js`.
   (مفتاح anon عام بطبيعته ومحمي بقواعد RLS. لا تضع مفتاح service_role أبداً.)
3. **GitHub:** أنشئ مستودعاً جديداً وارفع كل الملفات إلى الفرع `main`.
4. فعّل الموقع: Settings ← Pages ← Source: **GitHub Actions**. بعد دقيقة يظهر الرابط `https://USERNAME.github.io/REPO/`.
5. **الدخول بدون تأكيد البريد (اختياري):** Supabase ← Authentication ← Providers ← Email ← عطّل Confirm email.
6. أضف رابط الموقع في Authentication ← URL Configuration ← Site URL.

## تشغيله كبرنامج مستقل
- **كمبيوتر (Chrome/Edge):** افتح الرابط ← أيقونة "تثبيت التطبيق" في شريط العنوان.
- **أندرويد:** القائمة ← "تثبيت التطبيق". **آيفون:** مشاركة ← "إضافة إلى الشاشة الرئيسية".

## الملفات
`index.html` التطبيق · `config.js` إعدادات Supabase · `schema.sql` الجداول والصلاحيات · `sw.js` و`manifest.webmanifest` التثبيت · `.github/workflows/pages.yml` النشر التلقائي.

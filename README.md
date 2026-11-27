# BENHAMID — Flutter Android

مشروع Flutter يضم صفحة الكاشير الأصلية داخل WebView محلي.

## البنية
- `pubspec.yaml`: تعريف مشروع Flutter والحزم.
- `lib/main.dart`: نقطة تشغيل التطبيق وتهيئة WebView وأذونات الكاميرا.
- `assets/cashier.html`: ملف HTML الأصلي المرفق من المستخدم.
- `android/`: مشروع Android وGradle وملف MainActivity.
- `.github/workflows/main.yml`: بناء APK عبر GitHub Actions.

## البناء
1. فك ضغط المشروع وافتح المجلد الذي يحتوي `pubspec.yaml`.
2. ثبّت Flutter SDK وAndroid SDK وJava 17.
3. نفّذ `flutter pub get`.
4. نفّذ `flutter build apk --release`.
5. الناتج: `build/app/outputs/flutter-apk/app-release.apk`.

## حدود يجب معرفتها
- هذا مشروع مصدر، وليس APK جاهزاً.
- لا يمكن اعتبار البناء ناجحاً قبل تشغيله في بيئة Flutter/Android فعلية.
- صفحة HTML الأصلية تستخدم `localStorage` للتخزين المحلي.
- مزامنة الهاتف واللوحي في HTML تعتمد على `claude.use('db')`؛ هذه الخدمة غير متاحة تلقائياً داخل APK، لذلك لن تعمل المزامنة بين الأجهزة دون ربط Backend حقيقي.
- مكتبتا `html5-qrcode` و`xlsx` محمّلتان من CDN داخل HTML، لذا تحتاجان إنترنت عند تحميلهما. العمل دون إنترنت لا يضمن عمل الكاميرا أو تصدير Excel.
- الطباعة وتصدير الملفات يحتاجان اختباراً على جهاز Android فعلي؛ الكود الأصلي يستعمل واجهات تنزيل خاصة ببيئة Claude.

## Languages and currencies
The app now offers Arabic, French, and English UI selection, plus 154 ISO 4217 currency codes. MAD is the default. Changing currency changes the displayed currency code only; it does not perform exchange-rate conversion. Some secondary messages may remain untranslated in English.

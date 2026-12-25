# زورخانه شهر ایج

## ساخت APK از طریق GitHub Actions

این مخزن شامل گردش‌کار ابری ساخت APK است؛ بنابراین لازم نیست روی Debian، Android Studio یا Android SDK نصب کنید.

1. یک مخزن جدید در GitHub بسازید.
2. محتویات این پوشه را در مخزن قرار دهید و روی شاخه `main` ارسال (push) کنید.
3. در GitHub وارد زبانه **Actions** شوید.
4. گردش‌کار **Build Android APK** را انتخاب کنید و در صورت نیاز روی **Run workflow** بزنید.
5. پس از پایان موفق کار، اجرای مربوطه را باز کنید.
6. از قسمت **Artifacts** فایل `zourkhaneh-city-eij-release-apk` را دریافت کنید.
7. فایل ZIP دریافت‌شده را باز کنید؛ فایل `app-release.apk` داخل آن است.

## اجرای محلی (در صورت نصب Flutter و Android SDK)

```bash
flutter pub get
flutter run
flutter build apk --release
```

## وضعیت نسخه

این نسخه نمونه اولیه UI است. دکمه‌ها فعلاً مسیر نمایشی دارند و به پایگاه داده، ورود کاربران، اعلان‌ها یا پنل مدیریت متصل نیستند.

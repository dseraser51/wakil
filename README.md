<p align="center"><img src="https://github.com/dseraser51/wakil/releases/latest/download/Wakil-logo.png" width="180" alt="Wakil logo"></p>

<h1 align="center">وكيل — Wakil Terminal Agent</h1>

<p align="center">وكيل برمجة يعمل في الطرفية، بواجهة ذهبية/خضراء مميزة، يدعم أي مزود متوافق مع OpenAI.</p>

## التثبيت بأمر واحد (Windows PowerShell)

```powershell
irm https://github.com/dseraser51/wakil/releases/latest/download/install.ps1 | iex
```

ثم افتح طرفية جديدة واكتب:

```
Wakil
```

وأضف مزودك ومفتاحك من داخل الوكيل بالأمر `/provider add`.

## المميزات

- واجهة طرفية كاملة بلوحة أوامر `/` — تبديل النموذج والمزود والثيم وكل شيء
- إضافة مزودين من داخل الطرفية مع اختبار الاتصال وجلب النماذج
- عدة مفاتيح لنفس الخادم مع تدوير تلقائي وتبديل عند بلوغ الحد
- مفاتيح مشفرة على جهازك (DPAPI) أو متغيرات بيئة — لا تُرسل لأي مكان آخر
- أدوات ملفات وبحث وتحرير وأوامر، بموافقتك قبل أي كتابة أو تنفيذ
- نسخ ولصق كامل، عربي/إنجليزي، ملف تنفيذي واحد صغير دون أي تثبيتات إضافية

## إلغاء التثبيت

```
wakil uninstall
```

---

**المطوّر: عاطف بالهادي — Atef Belhadi**
© 2026 عاطف بالهادي — جميع الحقوق محفوظة

<div align="center">

[فارسی](README.fa.md) | [English](README.md)

</div>

<div align="center">
  <a href="Salvatores-RP/sl-logo.png"><img src="Salvatores-RP/sl-logo.png" width="112" height="112" alt="Salvatores logo" /></a>

  <h1>Salvatores RolePlay Source Code</h1>

  <p>
    <a href="https://vmp.ir/"><img src="https://img.shields.io/badge/Platform-VMP-c424ff?style=for-the-badge" alt="VMP" /></a>
    <a href="https://github.com/overextended/oxmysql"><img src="https://img.shields.io/badge/Database-OxMySQL-green?style=for-the-badge" alt="Database" /></a>
  </p>
</div>

---

## ویژگی ها

- **عملکرد بهینه‌شده** – بهبود بهره‌وری منابع و عملکرد سرور.
- **اسکریپت‌های اختصاصی** – اسکریپت‌های منحصربه‌فرد و سفارشی‌سازی‌شده.
- **منابع ویرایش‌شده** – شخصی‌سازی و بهبود منابع موجود.
- **نصب آسان** – فرآیند نصب و راه‌اندازی ساده.
- **تنظیمات انعطاف‌پذیر** – امکان پیکربندی آسان منابع سرور.
- **امکانات رول‌پلی** – طراحی‌شده برای ارائه تجربه‌ای جذاب و واقع‌گرایانه از رول‌پلی.

## پیش‌ نیازها

قبل از نصب، مطمئن شوید موارد زیر را در اختیار دارید:

- [VMP Server Artifacts](https://vmp.ir/server-files/)
- [MariaDB / MySQL](https://mariadb.org/)

## راهنمای نصب

برای راه‌اندازی سرور، مراحل زیر را به‌ترتیب دنبال کنید.

**1. آماده‌سازی فایل‌های سرور**

- در مسیر اصلی پوشه `Salvatores-RP`، در کنار پوشه `resources`، یک پوشه جدید با نام `server` ایجاد کنید.
- تمام فایل‌های دانلودشده Server Artifacts را درون پوشه `server` استخراج کنید.

**2. راه‌اندازی دیتابیس**

- فایل `db.sql` ارائه‌شده را در دیتابیس خود Import کنید.

**3. پیکربندی سرور**

- فایل `server.cfg` را باز کنید.
- تنظیمات موردنظر سرور را انجام دهید.
- منابع موردنیاز را پیکربندی کنید.

**4. اجرای سرور**

- فایل `start.bat` را اجرا کنید.
- منتظر بمانید تا تمام منابع سرور بارگذاری و راه‌اندازی شوند.

**5. از بازی لذت ببرید!**

- سرور شما آماده است. وارد بازی شوید و از تجربه رول‌پلی لذت ببرید!

---

## ساختار پروژه

```text
Salvatores-RP/
│
├── resources/
│   └── ...
│
├── server/
│   └── ...
│
├── db.sql
├── server.cfg
├── sl-logo.png
└── start.bat
```

## پشتیبانی

به راهنمایی نیاز دارید یا با مشکلی مواجه شده‌اید؟

- **Discord:** [Join Our Discord Server](https://discord.com/invite/UQxuKnEQ2B)
- **GitHub:** [Open an Issue](../../issues)

---

<p align="center">
  <b>Salvatores Roleplay - Created & Developed by Haj Mmd</b>
</p>
# إصلاحات تجربة مستخدم سطح مكتب أوبونتو (Ubuntu Desktop UX Fixes)
**استعادة أزرار التمرير في GTK3 وإصلاح اختصارات لوحة المفاتيح (`Ctrl+` / `Backspace`) وإدخال اللغات في LibreOffice على بيئة Wayland**

هذا المستودع يوفر حلولاً عملية ومجربة لمشكلتين شائعتين في بيئة سطح مكتب **Ubuntu GNOME (Wayland)**:
1. **اختفاء أسهم شريط التمرير وصعوبة سحب الشريط الرفيع** في تطبيقات GTK3 (`gtk.css`).
2. **تعطل اختصارات `Ctrl+` ومفتاح `Backspace` أو تعارض إدخال اللغات (العربية / التايلاندية / اليابانية)** في برنامج LibreOffice عند التشغيل عبر Snap أو Wayland (`fix-libreoffice-wayland.sh`).

---

# Ubuntu Desktop UX Fixes (GTK3 Scrollbar Steppers & LibreOffice Wayland Input)
*Engineered in Japan 🇯🇵 — Practical desktop ergonomics and input-method fixes for Ubuntu GNOME (Wayland / X11) users working across Arabic, Thai, Japanese, and English.*

This repository solves two common productivity bottlenecks on modern **Ubuntu GNOME** desktops:
1. **Vanishing GTK3 Scrollbar Arrows & Ultra-Thin Sliders (`gtk.css`):** Restores classic up/down stepper arrows (`pan-up-symbolic` / `pan-down-symbolic`) and widens the scrollbar thumb (`16–18px`) for precise navigation in long logs and documents.
2. **Broken `Ctrl+` Shortcuts, `Backspace`, and IME Switching in LibreOffice (`fix-libreoffice-wayland.sh`):** Fixes the known Snap sandbox and Wayland VCL input conflict where `Ctrl+C`/`Ctrl+V` and `Backspace` stop responding—or where switching between Arabic/Thai/Japanese IMEs breaks keyboard shortcuts.

---

# การแก้ไขปัญหา UX บน Ubuntu Desktop (ปุ่มลูกศร GTK3 และคีย์ลัด LibreOffice บน Wayland)
คลังโค้ดนี้รวบรวมวิธีแก้ไขปัญหาที่พบบ่อย 2 ประการสำหรับผู้ใช้งาน **Ubuntu GNOME (Wayland)** ที่ทำงานร่วมกับหลายภาษา (ไทย / อาหรับ / ญี่ปุ่น / อังกฤษ):
1. **กู้คืนปุ่มลูกศรเลื่อน (Steppers) และขยายแถบเลื่อน GTK3 (`gtk.css`):** ทำให้ปุ่มลูกศรขึ้น-ลงกลับมาใช้งานได้อีกครั้ง พร้อมเพิ่มความกว้างของแถบเลื่อนให้ลากได้แม่นยำในไฟล์ขนาดยาว
2. **แก้ไขปุ่มลัด `Ctrl+`, `Backspace` และการสลับภาษา (IME) ไม่ทำงานใน LibreOffice (`fix-libreoffice-wayland.sh`):** แก้ปัญหาการชนกันของระบบรับข้อมูลภาษา (IBus/XKB) บน Snap และ Wayland โดยสลับไปใช้แพ็กเกจ APT มาตรฐานร่วมกับ `GDK_BACKEND=x11` และ `SAL_USE_VCLPLUGIN=gtk3`

---

# Ubuntu デスクトップ UX 改善セット（GTK3 スクロールバー矢印復活 ＆ Wayland 環境 LibreOffice キー入力復旧）
Ubuntu GNOME（Wayland）環境で長文ドキュメントやソースコードを扱う際に発生する、2つの実用上のボトルネックを恒久的に解消する設定ファイル・スクリプト集です。
1. **GTK3 スクロールバーの上下矢印（ステッパー）復活 ＆ 幅広化（`gtk.css`）：** 現代の GNOME で廃止されたスクロールバー上下の矢印ボタンを強制復活させ、スライダー幅を `16〜18px` に太くして精密スクロールを可能にします。
2. **LibreOffice の `Ctrl+` ショートカット・`Backspace`・IME入力（日本語・アラビア語・タイ語等）の同時復旧（`fix-libreoffice-wayland.sh`）：** Snap 版のサンドボックス制約と Wayland VCL プラグインによる入力イベント横取りバグを解消するため、Ubuntu 標準の APT 版（`libreoffice-gtk3`）へ置き換えたうえで、ローカルの `.desktop` ランチャーに `GDK_BACKEND=x11 SAL_USE_VCLPLUGIN=gtk3` を組み込みます。

---

## 🛠️ التثبيت والتطبيق / Installation & Usage / การติดตั้งและใช้งาน / 導入手順

### 1. GTK3 Scrollbar Steppers (`gtk.css`)
    mkdir -p ~/.config/gtk-3.0
    cp gtk.css ~/.config/gtk-3.0/gtk.css

### 2. LibreOffice Input & Shortcut Fix (`fix-libreoffice-wayland.sh`)
    sudo snap remove libreoffice
    sudo apt update && sudo apt install -y libreoffice libreoffice-gtk3
    chmod +x fix-libreoffice-wayland.sh
    ./fix-libreoffice-wayland.sh

---

## ⚠️ ملاحظات تقنية / Technical Notes & Caveats / ข้อควรระวังทางเทคนิค / 技術的な注意点

* **AR (العربية):**
  * **لتطبيقات GTK3 فقط:** هذا الكود مخصص حصريًا لملف `~/.config/gtk-3.0/gtk.css` ولا ينطبق على تطبيقات GTK4 أو المتصفحات مثل Firefox و Chrome.
  * **تحذيرات الإيقاف (Deprecation Warnings):** تُعتبر خصائص مثل `-GtkScrollbar-has-backward-stepper` قديمة في إصدارات GTK3 الأحدث، لذا قد تظهر تحذيرات غير ضارة في الطرفية (Terminal)، لكنها ضرورية لإظهار أزرار الأسهم ولا تؤثر على الأداء.
* **EN (English):**
  * **GTK3 Only:** Strictly applies to `~/.config/gtk-3.0/gtk.css` (GTK3 apps). Does not affect GTK4 apps or custom-UI browsers like Firefox and Chrome.
  * **Deprecation Warnings:** Properties like `-GtkScrollbar-has-backward-stepper` trigger harmless deprecation warnings in the terminal on newer GTK3 builds, but remain required to force stepper arrows to render.
* **TH (ภาษาไทย):**
  * **สำหรับแอป GTK3 เท่านั้น:** โค้ดนี้ใช้ได้เฉพาะกับ `~/.config/gtk-3.0/gtk.css` (แอปพลิเคชัน GTK3) เท่านั้น ไม่มีผลกับแอป GTK4 หรือเบราว์เซอร์ที่มี UI เฉพาะตัวอย่าง Firefox และ Chrome
  * **คำเตือน Deprecation Warnings:** คุณสมบัติอย่าง `-GtkScrollbar-has-backward-stepper` อาจแสดงข้อความแจ้งเตือนใน Terminal บน GTK3 รุ่นใหม่ แต่ไม่มีอันตรายและจำเป็นต้องใส่ไว้เพื่อบังคับให้ปุ่มลูกศรแสดงผล
* **JA (日本語):**
  * **GTK3アプリ専用（GTK3 Only）：** `~/.config/gtk-3.0/gtk.css`（GTK3アプリ）専用であり、GTK4アプリや独自UIを持つ Firefox・Chrome には適用されません。
  * **非推奨警告（Deprecation Warnings）：** `-GtkScrollbar-has-backward-stepper` 等は新しいGTK3でターミナル上に無害な警告ログを出しますが、矢印ボタンを強制表示させるために不可欠であり動作には一切支障ありません。

---

## License
MIT License — Copyright (c) 2026 The-Rich-Modern-Magician


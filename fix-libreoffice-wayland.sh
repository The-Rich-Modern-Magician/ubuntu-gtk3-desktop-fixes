#!/usr/bin/env bash
# ============================================================================
# [AR] إصلاح اختصارات لوحة المفاتيح (Ctrl+) ومفتاح المسح (Backspace) وإدخال اللغات
#      في LibreOffice على بيئة Ubuntu Wayland.
# [EN] Fix LibreOffice Ctrl+ shortcuts, Backspace, and IME input (Arabic / Thai / Japanese)
#      on Ubuntu GNOME Wayland by forcing X11 backend + GTK3 VCL plugin.
# [TH] แก้ไขปัญหาปุ่มลัด (Ctrl+), Backspace และการพิมพ์ภาษา (ไทย / อาหรับ / ญี่ปุ่น)
#      ใน LibreOffice บน Ubuntu Wayland โดยบังคับใช้ X11 + GTK3
# [JA] Ubuntu Wayland 環境の LibreOffice で Ctrl+ ショートカット・Backspace・
#      IME入力（アラビア語・タイ語・日本語等）を同時に復旧させる設定スクリプト。
#
# Prerequisite / متطلب أساسي / ข้อกำหนดเบื้องต้น / 前提条件:
#   sudo snap remove libreoffice && sudo apt update && sudo apt install -y libreoffice libreoffice-gtk3
# ============================================================================

set -e

# [AR] نسخ ملفات التشغيل / [EN] Copy .desktop launchers / [TH] คัดลอกไฟล์ตัวเรียกใช้โปรแกรม / [JA] ランチャー設定をユーザー領域へコピー
mkdir -p ~/.local/share/applications
cp /usr/share/applications/libreoffice-*.desktop ~/.local/share/applications/

# [AR] فرض X11 و GTK3 / [EN] Force X11 backend + GTK3 plugin / [TH] บังคับใช้ X11 และ GTK3 / [JA] アイコン起動時も X11 + GTK3 を強制
sed -i 's|^Exec=libreoffice|Exec=env GDK_BACKEND=x11 SAL_USE_VCLPLUGIN=gtk3 libreoffice|g' ~/.local/share/applications/libreoffice-*.desktop

# [AR] تحديث قاعدة البيانات / [EN] Update desktop database / [TH] อัปเดตฐานข้อมูลแอปพลิเคชัน / [JA] アプリデータベースを更新
update-desktop-database ~/.local/share/applications/

echo "Done: LibreOffice launchers updated (GDK_BACKEND=x11 + SAL_USE_VCLPLUGIN=gtk3)."


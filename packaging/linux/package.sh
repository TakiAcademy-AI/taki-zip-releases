#!/bin/bash
# Đóng gói bản PyInstaller của TAKI ZIP cho Linux thành .deb và AppImage.
#   bash packaging/linux/package.sh <thư mục "TAKI ZIP" do PyInstaller tạo> <phiên bản> <icon 256px .png> <thư mục ra>
# Ra: taki-zip_<phiên bản>_amd64.deb, TAKI-ZIP-<phiên bản>-x86_64.AppImage
set -euo pipefail
SRC=$(cd "$1" && pwd); VER=$2; ICON=$3; OUT=$(mkdir -p "$4" && cd "$4" && pwd)
HERE=$(cd "$(dirname "$0")" && pwd)
[ -x "$SRC/TAKI ZIP" ] && [ -x "$SRC/taki-zip" ] || { echo "Không thấy 'TAKI ZIP' và 'taki-zip' trong $SRC"; exit 1; }
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

desktop_entry() { # $1 = Exec, $2 = Icon
  cat <<EOF
[Desktop Entry]
Type=Application
Name=TAKI ZIP
GenericName=Nén và giải nén tệp
Comment=Nén, mở, kiểm tra và giải nén tệp hàng loạt
Exec=$1 %F
Icon=$2
Terminal=false
Categories=Utility;Archiving;Compression;
MimeType=application/zip;application/x-7z-compressed;application/vnd.rar;application/x-rar;application/x-tar;application/gzip;application/x-bzip2;application/x-xz;application/zstd;
Keywords=zip;7z;rar;tar;nén;giải nén;
StartupWMClass=TAKI ZIP
EOF
}

# ---------- .deb: cài vào /opt/taki-zip, lệnh taki-zip trong /usr/bin ----------
D="$WORK/deb"
mkdir -p "$D/DEBIAN" "$D/opt" "$D/usr/bin" "$D/usr/share/applications" "$D/usr/share/icons/hicolor/256x256/apps"
cp -a "$SRC" "$D/opt/taki-zip"
ln -s /opt/taki-zip/taki-zip "$D/usr/bin/taki-zip"
cp "$ICON" "$D/usr/share/icons/hicolor/256x256/apps/taki-zip.png"
# "gui": mở tệp từ trình quản lý tệp truyền đường dẫn vào, CLI chỉ nhận đường dẫn sau lệnh gui
desktop_entry '"/opt/taki-zip/TAKI ZIP" gui' taki-zip > "$D/usr/share/applications/taki-zip.desktop"
cat > "$D/DEBIAN/control" <<EOF
Package: taki-zip
Version: $VER
Section: utils
Priority: optional
Architecture: amd64
Maintainer: TAKI Academy <noreply@taki.vn>
Installed-Size: $(du -sk "$D/opt" | cut -f1)
Depends: libegl1, libgl1, libxkbcommon0, libxkbcommon-x11-0, libnss3, libxcomposite1, libxdamage1, libxrandr2, libxtst6, libxkbfile1, libfontconfig1, libdbus-1-3, libxcb-cursor0, libxcb-icccm4, libxcb-keysyms1, libxcb-render-util0, libasound2 | libasound2t64
Homepage: https://github.com/TakiAcademy-AI/taki-zip-releases
Description: TAKI ZIP - nén, mở và giải nén tệp hàng loạt
 Ứng dụng tiếng Việt để nén, mở, kiểm tra và giải nén tệp hàng loạt
 (ZIP, 7Z, RAR, TAR...) ngay trên máy, không cần tài khoản hay mạng.
EOF
# Ubuntu 24.04 trở lên chặn user namespace của ứng dụng không có hồ sơ AppArmor, khiến tiến trình Chromium của
# QtWebEngine không mở được. Cài hồ sơ cho phép userns như Chrome/VS Code làm (chỉ khi máy có AppArmor 4).
cat > "$D/DEBIAN/postinst" <<'EOF'
#!/bin/sh
set -e
if [ -f /etc/apparmor.d/abi/4.0 ] && command -v apparmor_parser >/dev/null 2>&1; then
  cat > /etc/apparmor.d/taki-zip <<'PROFILE'
abi <abi/4.0>,
include <tunables/global>

profile taki-zip /opt/taki-zip/** flags=(unconfined) {
  userns,
  include if exists <local/taki-zip>
}
PROFILE
  apparmor_parser -r /etc/apparmor.d/taki-zip || true
fi
command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database -q /usr/share/applications || true
command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache -q -t /usr/share/icons/hicolor || true
exit 0
EOF
cat > "$D/DEBIAN/postrm" <<'EOF'
#!/bin/sh
set -e
if [ "$1" = "remove" ] || [ "$1" = "purge" ]; then
  if [ -f /etc/apparmor.d/taki-zip ]; then
    command -v apparmor_parser >/dev/null 2>&1 && apparmor_parser -R /etc/apparmor.d/taki-zip 2>/dev/null || true
    rm -f /etc/apparmor.d/taki-zip
  fi
fi
exit 0
EOF
chmod 755 "$D/DEBIAN/postinst" "$D/DEBIAN/postrm"
DEB="$OUT/taki-zip_${VER}_amd64.deb"
dpkg-deb --root-owner-group --build "$D" "$DEB" >/dev/null
echo "Đã tạo $DEB"

# ---------- AppImage ----------
A="$WORK/AppDir"
mkdir -p "$A/usr/lib"
cp -a "$SRC" "$A/usr/lib/taki-zip"
cp "$ICON" "$A/taki-zip.png"
desktop_entry taki-zip taki-zip > "$A/taki-zip.desktop"
cp "$HERE/AppRun" "$A/AppRun"
chmod 755 "$A/AppRun"
TOOL="$WORK/appimagetool"
curl -fsSL -o "$TOOL" https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage
chmod +x "$TOOL"
IMG="$OUT/TAKI-ZIP-${VER}-x86_64.AppImage"
ARCH=x86_64 "$TOOL" --appimage-extract-and-run --no-appstream "$A" "$IMG" >/dev/null
echo "Đã tạo $IMG"

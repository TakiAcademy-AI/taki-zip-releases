# TAKI ZIP — bản cài đặt

Ứng dụng tiếng Việt để **nén, mở, kiểm tra và giải nén tệp hàng loạt** ngay trên máy. Không cần tài khoản, không cần mạng, tệp gốc luôn được giữ nguyên.

Thả nhiều gói nén vào một lần, xem trước nơi giải nén và trạng thái từng gói rồi bấm giải nén. Gói nào lỗi thì chạy lại riêng gói đó, các gói khác vẫn chạy bình thường.

## ⬇️ Tải về

**[Tải bản mới nhất](https://github.com/TakiAcademy-AI/taki-zip-releases/releases/latest)**, rồi chọn tệp ở mục **Assets**:

| Máy | Tệp |
|---|---|
| Windows 10/11 (64-bit) | `TAKI-ZIP-Windows-x64-Setup.exe` (bộ cài) hoặc `TAKI-ZIP-Windows-x64-portable.zip` (giải nén là chạy, không cần cài) |
| macOS, máy chip Apple (M1–M4) | `TAKI-ZIP-macOS-arm64.dmg` |
| macOS, máy Intel | `TAKI-ZIP-macOS-x86_64.dmg` |
| Ubuntu, Debian, Linux Mint | `taki-zip_<phiên bản>_amd64.deb` |
| Các bản Linux khác | `TAKI-ZIP-<phiên bản>-x86_64.AppImage` |

Không biết máy Mac dùng chip gì: menu Apple → **About This Mac**, dòng **Chip** ghi "Apple M…" thì tải bản arm64, ghi "Intel" thì tải bản x86_64.

## Làm được gì

| Định dạng | Tạo mới | Mở, kiểm tra, giải nén |
|---|---|---|
| ZIP | Có, đặt được mật khẩu AES-256 | Có, kể cả gói có mật khẩu |
| 7Z | Có, mật khẩu AES-256, ẩn được tên tệp | Có |
| RAR4, RAR5 | Cần cài thêm `rar` của RARLAB | Có, kể cả gói có mật khẩu và gói chia nhiều phần |
| TAR, TAR.GZ, TAR.BZ2, TAR.XZ, TAR.ZST | Có | Có |
| GZ, BZ2, XZ, ZST (một tệp) | Có | Có |

Tên tệp tiếng Việt có dấu được giữ đúng khi nén và giải nén.

## Cài đặt trên Windows

1. Mở tệp `TAKI-ZIP-Windows-x64-Setup.exe`. Bộ cài cài cho tài khoản đang dùng, không cần quyền quản trị.
2. Bộ cài chưa ký số nên Windows hiện "Windows protected your PC": bấm **More info** rồi **Run anyway**.
3. Ở bước chọn thêm, có thể đưa TAKI ZIP vào menu chuột phải của Explorer (**Nén bằng TAKI ZIP**, **Mở gói bằng TAKI ZIP**, **Giải nén tại đây**, **Giải nén vào…**) và tạo biểu tượng trên màn hình nền.

Gỡ cài đặt: **Settings → Apps → Installed apps → TAKI ZIP → Uninstall**.

## Cài đặt trên macOS

1. Mở tệp `.dmg` vừa tải, kéo **TAKI ZIP** vào thư mục **Applications**.
2. Lần đầu mở: chuột phải vào **TAKI ZIP** trong Applications → **Open**, rồi bấm **Open** lần nữa. Bản cài chưa được Apple ký nên macOS hỏi xác nhận một lần.
3. Nếu macOS vẫn chặn: vào **System Settings → Privacy & Security**, kéo xuống, bấm **Open Anyway**.

## Cài đặt trên Linux

- Ubuntu, Debian, Linux Mint: `sudo apt install ./taki-zip_<phiên bản>_amd64.deb`, rồi mở **TAKI ZIP** từ menu ứng dụng hoặc gõ lệnh `taki-zip`. Gỡ: `sudo apt remove taki-zip`.
- Bản Linux khác: cho phép chạy tệp AppImage (`chmod +x TAKI-ZIP-*.AppImage`) rồi mở nó. Máy báo thiếu FUSE thì cài `libfuse2` (Ubuntu 22.04) hoặc `libfuse2t64` (Ubuntu 24.04).
- Chạy được trên Ubuntu 22.04 trở lên và các bản tương đương.

## Đọc và tạo RAR

Bản cài trên mọi máy đã kèm 7-Zip để mở và giải nén RAR (kể cả RAR5 có mật khẩu và bộ chia nhiều phần), không phải cài thêm. Muốn **tạo** gói RAR thì cần công cụ `rar` chính hãng của RARLAB: Windows cài WinRAR, Linux `sudo apt install rar`, macOS tải bản dòng lệnh RAR từ trang RARLAB (hoặc dùng ZIP / 7Z có sẵn). TAKI ZIP không tự ghi định dạng RAR.

## Riêng tư

- Mật khẩu chỉ nằm trong bộ nhớ khi đang xử lý, không ghi vào lịch sử, nhật ký hay báo cáo.
- Giải nén ra vùng tạm, kiểm tra xong mới đưa vào thư mục đích. Đường dẫn nguy hiểm trong gói nén bị chặn.
- Dữ liệu ứng dụng nằm ở `%APPDATA%\TAKI ZIP` (Windows), `~/Library/Application Support/TAKI ZIP` (macOS), `~/.local/share/taki-zip` (Linux). Cài bản mới đè lên vẫn giữ cài đặt và lịch sử.

## Kiểm tra tệp tải về

Mỗi bản phát hành kèm tệp `SHA256SUMS.txt`. Trên Windows, mở PowerShell ở thư mục chứa tệp vừa tải rồi chạy:

```powershell
Get-FileHash .\TAKI-ZIP-Windows-x64-Setup.exe -Algorithm SHA256
```

Trên macOS, Linux: `shasum -a 256 <tên tệp>`. Kết quả phải trùng với dòng tương ứng trong `SHA256SUMS.txt`.

## Thành phần bên thứ ba

Bản cài đóng kèm 7-Zip 24.09 (GNU LGPL, kèm giới hạn unRAR), chỉ dùng để đọc RAR. Ứng dụng còn dùng PySide6 / Qt 6 (LGPL-3.0), py7zr (LGPL-2.1+), pyzipper (MIT), zstandard (BSD-3-Clause), rarfile (ISC) và phông Be Vietnam Pro (SIL OFL 1.1). Giấy phép của 7-Zip và của phông chữ nằm trong bản cài.

# TAKI ZIP — bản cài đặt

Ứng dụng tiếng Việt để **nén, mở, kiểm tra và giải nén tệp hàng loạt** ngay trên máy. Không cần tài khoản, không cần mạng, tệp gốc luôn được giữ nguyên.

Thả nhiều gói nén vào một lần, xem trước nơi giải nén và trạng thái từng gói rồi bấm giải nén. Gói nào lỗi thì chạy lại riêng gói đó, các gói khác vẫn chạy bình thường.

![Trang chủ TAKI ZIP](anh/01-trang-chu.png)

Xem thêm ảnh thực tế ở mục [Ảnh chụp ứng dụng](#ảnh-chụp-ứng-dụng).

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

## Ảnh chụp ứng dụng

Bấm vào từng ảnh để phóng to cỡ đầy đủ. Dữ liệu trong ảnh là hồ sơ minh họa.

| | |
|---|---|
| [![Tạo gói nén và xem trước cây thư mục](anh/02-tao-goi-nen.png)](anh/02-tao-goi-nen.png) **Tạo gói nén và xem trước cây thư mục** | [![Chia gói nhiều phần kèm SHA-256](anh/03-chia-nhieu-phan.png)](anh/03-chia-nhieu-phan.png) **Chia gói nhiều phần kèm SHA-256** |
| [![Trình xem nội dung gói nén](anh/04-trinh-xem-goi.png)](anh/04-trinh-xem-goi.png) **Duyệt cây thư mục trong gói trước khi giải nén** | [![Xem nhanh văn bản ngay trong gói](anh/05-xem-nhanh-noi-dung.png)](anh/05-xem-nhanh-noi-dung.png) **Xem nhanh nội dung tệp không cần giải nén** |
| [![Giải nén hàng loạt nhiều định dạng](anh/06-giai-nen-hang-loat.png)](anh/06-giai-nen-hang-loat.png) **Giải nén hàng loạt (ZIP, 7Z, RAR5, bộ nhiều phần)** | [![Kiểm tra an toàn trước khi giải nén](anh/07-kiem-tra-truoc-giai-nen.png)](anh/07-kiem-tra-truoc-giai-nen.png) **Kiểm tra dung lượng, quyền ghi và an toàn trước khi chạy** |
| [![Đối chiếu mã toàn vẹn SHA-256](anh/08-doi-chieu-sha256.png)](anh/08-doi-chieu-sha256.png) **Kiểm tra toàn vẹn và đối chiếu mã SHA-256** | [![Thư viện Preset ở chế độ tối](anh/09-che-do-toi.png)](anh/09-che-do-toi.png) **Thư viện Preset làm việc và giao diện Chế độ tối** |

## Cài đặt trên Windows

1. Mở tệp `TAKI-ZIP-Windows-x64-Setup.exe`. Bộ cài cài cho tài khoản đang dùng, không cần quyền quản trị.
2. Bộ cài chưa ký số nên Windows hiện "Windows protected your PC": bấm **More info** rồi **Run anyway**.
3. Ở bước chọn thêm, có thể đưa TAKI ZIP vào menu chuột phải của Explorer (**Nén bằng TAKI ZIP**, **Mở gói bằng TAKI ZIP**, **Giải nén tại đây**, **Giải nén vào…**) và tạo biểu tượng trên màn hình nền.

Gỡ cài đặt: **Settings → Apps → Installed apps → TAKI ZIP → Uninstall**.

## Cài đặt trên macOS

1. Mở tệp `.dmg` vừa tải, kéo **TAKI ZIP** vào thư mục **Applications**.
2. Mở **TAKI ZIP** trực tiếp từ Applications hoặc Launchpad — bản cài macOS đã được **ký số Apple Developer ID và công chứng (Notarized & Stapled)** nên mở ngay không bị Gatekeeper chặn.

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

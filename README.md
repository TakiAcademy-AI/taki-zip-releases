# TAKI ZIP — bản cài đặt

Ứng dụng tiếng Việt để **nén, mở, kiểm tra và giải nén tệp hàng loạt** ngay trên máy. Không cần tài khoản, không cần mạng, tệp gốc luôn được giữ nguyên.

Thả nhiều gói nén vào một lần, xem trước nơi giải nén và trạng thái từng gói rồi bấm giải nén. Gói nào lỗi thì chạy lại riêng gói đó, các gói khác vẫn chạy bình thường.

## ⬇️ Tải về

**[Tải bản mới nhất](https://github.com/TakiAcademy-AI/taki-zip-releases/releases/latest)**, rồi chọn tệp ở mục **Assets**:

| Máy | Tệp |
|---|---|
| macOS, máy chip Apple (M1–M4) | `TAKI-ZIP-macOS-arm64.dmg` |

Bản cho Windows, Linux và Mac chip Intel sẽ có sau.

Không biết máy Mac dùng chip gì: menu Apple → **About This Mac**, dòng **Chip** ghi "Apple M…" là chip Apple.

## Làm được gì

| Định dạng | Tạo mới | Mở, kiểm tra, giải nén |
|---|---|---|
| ZIP | Có, đặt được mật khẩu AES-256 | Có, kể cả gói có mật khẩu |
| 7Z | Có, mật khẩu AES-256, ẩn được tên tệp | Có |
| RAR4, RAR5 | Cần cài thêm `rar` của RARLAB | Có, kể cả gói có mật khẩu và gói chia nhiều phần |
| TAR, TAR.GZ, TAR.BZ2, TAR.XZ, TAR.ZST | Có | Có |
| GZ, BZ2, XZ, ZST (một tệp) | Có | Có |

Tên tệp tiếng Việt có dấu được giữ đúng khi nén và giải nén.

## Cài đặt trên macOS

1. Mở tệp `.dmg` vừa tải, kéo **TAKI ZIP** vào thư mục **Applications**.
2. Lần đầu mở: chuột phải vào **TAKI ZIP** trong Applications → **Open**, rồi bấm **Open** lần nữa. Bản cài chưa được Apple ký nên macOS hỏi xác nhận một lần.
3. Nếu macOS vẫn chặn: vào **System Settings → Privacy & Security**, kéo xuống, bấm **Open Anyway**.

Muốn tạo được gói RAR thì cài thêm `rar` của RARLAB (`brew install --cask rar`). TAKI ZIP không tự ghi định dạng RAR.

## Riêng tư

- Mật khẩu chỉ nằm trong bộ nhớ khi đang xử lý, không ghi vào lịch sử, nhật ký hay báo cáo.
- Giải nén ra vùng tạm, kiểm tra xong mới đưa vào thư mục đích. Đường dẫn nguy hiểm trong gói nén bị chặn.
- Dữ liệu ứng dụng nằm ở `~/Library/Application Support/TAKI ZIP`. Cài bản mới đè lên vẫn giữ cài đặt và lịch sử.

## Kiểm tra tệp tải về

Mỗi bản phát hành kèm tệp `SHA256SUMS.txt`. Mở Terminal ở thư mục chứa tệp vừa tải rồi chạy:

```bash
shasum -a 256 TAKI-ZIP-macOS-arm64.dmg
```

Kết quả phải trùng với dòng tương ứng trong `SHA256SUMS.txt`.

## Thành phần bên thứ ba

Bản cài đóng kèm 7-Zip 24.09 (GNU LGPL, kèm giới hạn unRAR), chỉ dùng để đọc RAR. Ứng dụng còn dùng PySide6 / Qt 6 (LGPL-3.0), py7zr (LGPL-2.1+), pyzipper (MIT), zstandard (BSD-3-Clause), rarfile (ISC) và phông Be Vietnam Pro (SIL OFL 1.1). Giấy phép của 7-Zip và của phông chữ nằm trong bản cài.

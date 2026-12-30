<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Status Page"></p>

# Showcase: SDK HiTechCloud Status Page

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Đọc trạng thái dịch vụ và kiểm chữ ký webhook sự cố của HiTechCloud Status Page.

Tải về: [PowerPoint](hitechcloud-status-page-sdk-vi.pptx) · [PDF](hitechcloud-status-page-sdk-vi.pdf)

## Phản ứng khi có sự cố, khỏi tải lại trang

| Trước đây | Với dự án này |
| --- | --- |
| Bộ phận hỗ trợ biết sự cố qua lời khách | Webhook có ký gửi tin vào kênh chat của bạn |
| Ứng dụng báo lỗi mà không giải thích | Ứng dụng đọc trạng thái và nói rõ cho người dùng |
| Đoạn mã gọi API chép từ wiki rồi mỗi nơi sửa một kiểu | Mỗi ngôn ngữ có client kèm kiểm thử, sinh từ cùng một manifest |
| Gặp mã 429 là cả script dừng | Client chờ theo Retry-After rồi thử lại, tối đa 3 lần |

## Đọc, nhúng, theo dõi

<img src="images/features-vi.png" alt="Trạng thái JSON; Huy hiệu SVG; Atom và RSS; Webhook có ký; Cho cả máy chủ và di động; Không cần quản lý khoá">

## Sự cố tới được đội của bạn

<img src="images/flow-vi.png" alt="Đăng sự cố → Gửi webhook → Kiểm chữ ký → Thông báo">

## Bên trong kho mã

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 4 endpoint |
| Nhóm endpoint: 1 | public |
| Hàm kiểm chữ ký webhook | Kiểm chữ ký webhook trên thân thô, có ở mọi ngôn ngữ |
| hitechcloud-status-page-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Cài đặt và gọi lần đầu

1. Tạo website hoặc trang trong cổng rồi xuất bản
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/status-page-sdk
cargo add hitechcloud-status-page

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-status-page-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1
```

## Nên biết trước

- **Webhook không có timestamp.** Chỉ thân được ký: hãy lưu mã sự kiện và bỏ qua lần lặp
- **Lưu đệm 20 giây.** Phản hồi công khai có thể cũ tối đa 20 giây
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-status-page-sdk-vi.pdf)

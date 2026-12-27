> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud Status Page

[![CI](https://github.com/hitechcloudvn/hitechcloud-status-page-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-status-page-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Trang trạng thái lưu trữ sẵn: endpoint đọc công khai (JSON, huy hiệu SVG, Atom/RSS) và webhook có ký cho sự kiện sự cố/bảo trì. Quản lý trang trong cổng khách hàng.

Bộ SDK chính thức cho **HiTechCloud Status Page** bằng 11 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. Gồm 4 endpoint trong 1 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://status-page.hitechcloud.vn` |
| Xác thực | Không cần (endpoint công khai) |
| Cổng quản lý (tạo khoá, cấu hình) | <https://portal-status.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/> |
| Package Laravel | [hitechcloudvn/hitechcloud-status-page-laravel](https://github.com/hitechcloudvn/hitechcloud-status-page-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_STATUS_PAGE_URL` | URL gốc (mặc định `https://status-page.hitechcloud.vn`) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-status-page-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-status-page-sdk/releases/download/v0.2.0/hitechcloud-status-page-0.2.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-status-page @ git+https://github.com/hitechcloudvn/hitechcloud-status-page-sdk@v0.2.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-status-page-sdk/go@v0.2.0` |
| PHP 8.1+ | `composer require hitechcloud/status-page-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/status-page-sdk)) |
| Java 17+ | tải `hitechcloud-status-page-0.2.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-status-page:0.2.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.StatusPage.0.2.0.nupkg` trong release (`dotnet add package HiTechCloud.StatusPage` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-status-page", git: "https://github.com/hitechcloudvn/hitechcloud-status-page-sdk", tag: "v0.2.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-status-page` ([crates.io](https://crates.io/crates/hitechcloud-status-page)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-status-page-kotlin:0.2.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-status-page-sdk.git", from: "0.2.0")`, product `HiTechCloudStatusPage` |
| Dart 3.3+ / Flutter | `hitechcloud_status_page: {git: {url: https://github.com/hitechcloudvn/hitechcloud-status-page-sdk.git, path: dart, ref: v0.2.0}}` (`dart pub add hitechcloud_status_page` khi đã lên pub.dev) |

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `public` | GET | `/{slug}/status.json` | Trạng thái trang dạng JSON: chỉ báo tổng, thành phần (trạng thái, uptime 90 ngày), sự cố đang mở, bảo trì sắp tới. CORS *. |
| `public` | GET | `/{slug}/badge.svg` | Huy hiệu trạng thái SVG (image/svg+xml, CORS *). |
| `public` | GET | `/{slug}/feed.atom` | Nguồn Atom sự cố đang mở và gần đây (14 ngày). |
| `public` | GET | `/{slug}/feed.rss` | Nguồn RSS sự cố đang mở và gần đây (14 ngày). |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Webhook

HiTechCloud Status Page ký mỗi lần gửi trong header `X-HiTechCloud-Signature`. Hãy xác minh trên **thân thô** trước khi parse; mọi SDK có hàm `verifyWebhook` / `verify_webhook` / `VerifyWebhook` và hàm trả boolean (so sánh thời gian hằng).

Sự kiện: `incident.created`, `incident.updated`, `incident.resolved`, `maintenance.scheduled`.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Giới hạn

Phản hồi được đệm 20 s; JSON Cache-Control max-age=20, badge/feed max-age=60. Không công bố hạn mức lượt gọi.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

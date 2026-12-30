<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Status Page: Đọc trạng thái dịch vụ và kiểm chữ ký webhook sự cố của HiTechCloud Status Page"></p>

# SDK HiTechCloud Status Page

[English](README.md) · **Tiếng Việt**

Bộ thư viện cho phần công khai của HiTechCloud Status Page: trạng thái dạng JSON, huy hiệu SVG, nguồn tin Atom, RSS và webhook có ký cho sự cố, bảo trì. Dành cho lập trình viên muốn hiển thị hoặc phản ứng theo trạng thái dịch vụ. Đọc không cần khoá; trang được quản lý trong cổng.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-status-page-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-status-page-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Đọc, nhúng, theo dõi: Trạng thái JSON; Huy hiệu SVG; Atom và RSS; Webhook có ký; Cho cả máy chủ và di động; Không cần quản lý khoá"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Đăng sự cố → Gửi webhook → Kiểm chữ ký → Thông báo"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-status-page-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-status-page-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://status-page.hitechcloud.vn` |
| Xác thực | Không cần (endpoint công khai) |
| Cổng quản lý (tạo khoá, cấu hình) | <https://portal-status.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/> |
| Package Laravel | [hitechcloudvn/hitechcloud-status-page-laravel](https://github.com/hitechcloudvn/hitechcloud-status-page-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-status-page-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-status-page-sdk/releases/download/v0.2.1/hitechcloud-status-page-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-status-page @ git+https://github.com/hitechcloudvn/hitechcloud-status-page-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-status-page-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/status-page-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/status-page-sdk)) |
| Java 17+ | tải `hitechcloud-status-page-0.2.1.jar` trong release (Maven `vn.hitechcloud:hitechcloud-status-page:0.2.1` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.StatusPage.0.2.1.nupkg` trong release (`dotnet add package HiTechCloud.StatusPage` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-status-page", git: "https://github.com/hitechcloudvn/hitechcloud-status-page-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-status-page` ([crates.io](https://crates.io/crates/hitechcloud-status-page)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-status-page-kotlin:0.2.1")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-status-page-sdk.git", from: "0.2.1")`, product `HiTechCloudStatusPage` |
| Dart 3.3+ / Flutter | `hitechcloud_status_page: {git: {url: https://github.com/hitechcloudvn/hitechcloud-status-page-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_status_page` khi đã lên pub.dev) |

## Bắt đầu nhanh

**TypeScript**

```ts
import { StatusPage } from "hitechcloud-status-page";

const client = new StatusPage();
```

**Python**

```python
from hitechcloud_status_page import StatusPage

client = StatusPage()  # đọc HITECHCLOUD_STATUS_PAGE_* từ biến môi trường
```

**Go**

```go
client, err := statuspage.NewClient(statuspage.Options{}) // đọc HITECHCLOUD_STATUS_PAGE_*
```

**Kotlin**

```kotlin
val client = StatusPage() // đọc HITECHCLOUD_STATUS_PAGE_*
```

**Swift**

```swift
let client = try StatusPage() // đọc HITECHCLOUD_STATUS_PAGE_*
```

**Dart / Flutter**

```dart
final client = StatusPage(); // đọc HITECHCLOUD_STATUS_PAGE_*
```

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_STATUS_PAGE_URL` | URL gốc (mặc định `https://status-page.hitechcloud.vn`) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Đọc trạng thái là công khai. `{slug}` là tên trang (3 đến 48 ký tự a-z, 0-9 và gạch nối). Trang có tên miền riêng dùng cùng đường dẫn nhưng bỏ `/{slug}`. Chỉ trang đã xuất bản của dịch vụ đang hoạt động mới trả lời; còn lại trả trang HTML `404`.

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

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `404 HTML page (text/html) for unknown/unpublished pages; no JSON error body.`.

## Giới hạn

Phản hồi được đệm 20 s; JSON Cache-Control max-age=20, badge/feed max-age=60. Không công bố hạn mức lượt gọi.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)

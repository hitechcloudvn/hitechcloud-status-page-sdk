<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Status Page SDK: Read service status and verify incident webhooks of HiTechCloud Status Page"></p>

# HiTechCloud Status Page SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for the public side of HiTechCloud Status Page: status as JSON, an SVG badge, Atom and RSS feeds, and signed webhooks for incidents and maintenance. For developers who show or react to the status of a service. No key is needed to read; pages are managed in the portal.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-status-page-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-status-page-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="Read, embed, subscribe: Status as JSON; SVG badge; Atom and RSS; Signed webhooks; Server and mobile languages; No API key to manage"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Incident is posted → Webhook is sent → Verify → Notify"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-status-page-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-status-page-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://status-page.hitechcloud.vn` |
| Authentication | None (public endpoints) |
| Portal (keys, settings) | <https://portal-status.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/> |
| Laravel package | [hitechcloudvn/hitechcloud-status-page-laravel](https://github.com/hitechcloudvn/hitechcloud-status-page-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-status-page-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-status-page-sdk/releases/download/v0.2.1/hitechcloud-status-page-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-status-page @ git+https://github.com/hitechcloudvn/hitechcloud-status-page-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-status-page-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/status-page-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/status-page-sdk)) |
| Java 17+ | download `hitechcloud-status-page-0.2.1.jar` from the release (Maven `vn.hitechcloud:hitechcloud-status-page:0.2.1` once published) |
| C# / .NET 8 | download `HiTechCloud.StatusPage.0.2.1.nupkg` from the release (`dotnet add package HiTechCloud.StatusPage` once published) |
| Ruby 3.1+ | `gem "hitechcloud-status-page", git: "https://github.com/hitechcloudvn/hitechcloud-status-page-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-status-page` ([crates.io](https://crates.io/crates/hitechcloud-status-page)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-status-page-kotlin:0.2.1")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-status-page-sdk.git", from: "0.2.1")`, product `HiTechCloudStatusPage` |
| Dart 3.3+ / Flutter | `hitechcloud_status_page: {git: {url: https://github.com/hitechcloudvn/hitechcloud-status-page-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_status_page` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { StatusPage } from "hitechcloud-status-page";

const client = new StatusPage();
```

**Python**

```python
from hitechcloud_status_page import StatusPage

client = StatusPage()  # reads HITECHCLOUD_STATUS_PAGE_* from the environment
```

**Go**

```go
client, err := statuspage.NewClient(statuspage.Options{}) // reads HITECHCLOUD_STATUS_PAGE_*
```

**Kotlin**

```kotlin
val client = StatusPage() // reads HITECHCLOUD_STATUS_PAGE_*
```

**Swift**

```swift
let client = try StatusPage() // reads HITECHCLOUD_STATUS_PAGE_*
```

**Dart / Flutter**

```dart
final client = StatusPage(); // reads HITECHCLOUD_STATUS_PAGE_*
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_STATUS_PAGE_URL` | Base URL (default `https://status-page.hitechcloud.vn`) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Reading is public. `{slug}` is the page name (3 to 48 characters, a-z, 0-9 and hyphen). A page with its own domain serves the same paths without `/{slug}`. Only published pages of active services answer; others return a `404` HTML page.

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `public` | GET | `/{slug}/status.json` | Machine-readable page status: overall indicator, components (status, 90-day uptime), active incidents, scheduled maintenances. CORS *. |
| `public` | GET | `/{slug}/badge.svg` | SVG status badge (image/svg+xml, CORS *). |
| `public` | GET | `/{slug}/feed.atom` | Atom feed of active and recent (14 days) incidents. |
| `public` | GET | `/{slug}/feed.rss` | RSS feed of active and recent (14 days) incidents. |

Call any other path with the generic `request` method of each client.

## Webhooks

HiTechCloud Status Page signs every delivery in `X-HiTechCloud-Signature`. Verify the **raw** request body before parsing it; every SDK exposes `verifyWebhook` / `verify_webhook` / `VerifyWebhook` and a boolean helper (constant-time comparison).

Events: `incident.created`, `incident.updated`, `incident.resolved`, `maintenance.scheduled`.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `404 HTML page (text/html) for unknown/unpublished pages; no JSON error body.`.

## Limits

Responses are cached 20 s in-process; JSON is served with Cache-Control max-age=20, badge/feeds max-age=60. No published request quota.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)

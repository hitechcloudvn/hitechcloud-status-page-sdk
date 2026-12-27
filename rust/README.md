# hitechcloud-status-page (Rust)

Official Rust SDK for HiTechCloud Status Page. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-status-page = { git = "https://github.com/hitechcloudvn/hitechcloud-status-page-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_status_page::{Client, Options};

# async fn run() -> Result<(), hitechcloud_status_page::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_STATUS_PAGE_URL
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.

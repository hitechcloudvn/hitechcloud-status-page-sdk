# hitechcloud-status-page (Ruby)

Official Ruby SDK for HiTechCloud Status Page. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-status-page", git: "https://github.com/hitechcloudvn/hitechcloud-status-page-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/status_page"

client = HiTechCloudStatusPage::Client.new # reads HITECHCLOUD_STATUS_PAGE_URL
```

Errors inherit from `HiTechCloudStatusPage::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.

<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Status Page SDK"></p>

# HiTechCloud Status Page SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Read service status and verify incident webhooks of HiTechCloud Status Page.

Download: [PowerPoint](hitechcloud-status-page-sdk-en.pptx) · [PDF](hitechcloud-status-page-sdk-en.pdf)

## React to incidents, do not refresh

| Before | With this project |
| --- | --- |
| Support learns about an incident from customers | A signed webhook opens a message in your own chat |
| Your application shows an error without an explanation | It reads the status and tells the user what is known |
| Request code is copied from a wiki page and slowly diverges | A tested client per language, all generated from the same manifest |
| A 429 answer stops the whole script | The client waits for Retry-After and tries again, up to 3 times |

## Read, embed, subscribe

<img src="images/features-en.png" alt="Status as JSON; SVG badge; Atom and RSS; Signed webhooks; Server and mobile languages; No API key to manage">

## An incident reaches your team

<img src="images/flow-en.png" alt="Incident is posted → Webhook is sent → Verify → Notify">

## Inside this repository

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 4 endpoints |
| Endpoint groups: 1 | public |
| Webhook helpers | Verify the signature of a delivery on the raw body, in every language |
| hitechcloud-status-page-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## Set up and make the first call

1. Create the site or page in the portal and publish it
2. Install the package for your language, see the Install table
3. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/status-page-sdk
cargo add hitechcloud-status-page

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-status-page-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1
```

## Know this first

- **Webhooks carry no timestamp.** Only the body is signed: store the event ID and ignore repeats
- **Cached for 20 seconds.** The public answers may be up to 20 seconds old
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-status-page-sdk-en.pdf)

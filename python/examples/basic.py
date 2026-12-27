"""Example: credentials come from HITECHCLOUD_STATUS_PAGE_KEY."""

from hitechcloud_status_page import ApiError, StatusPage


def main() -> None:
    client = StatusPage()
    try:
        print("Client ready:", client.transport.base_url)
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()

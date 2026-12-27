# HiTechCloud Status Page — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-status-page:0.1.0` (Java 17+).

```java
StatusPageClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_STATUS_PAGE_KEY"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.

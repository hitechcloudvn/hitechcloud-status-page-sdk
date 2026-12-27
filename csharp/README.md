# HiTechCloud Status Page — .NET SDK

NuGet package: `HiTechCloud.StatusPage` (.NET 8).

```csharp
using HiTechCloud.StatusPage;

var client = new StatusPageClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_STATUS_PAGE_KEY") });
```

Build and test: `dotnet test tests/HiTechCloud.StatusPage.Tests`. See the repository [README](../README.md) for the full guide.

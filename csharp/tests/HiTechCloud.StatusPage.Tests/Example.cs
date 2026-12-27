// Example (not a test): credentials come from HITECHCLOUD_STATUS_PAGE_KEY.
using System;
using System.Threading.Tasks;
using HiTechCloud.StatusPage;

namespace HiTechCloud.StatusPage.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new StatusPageClient();
            try
            {
                await Task.CompletedTask;
                Console.WriteLine("Client ready: " + client.Transport.BaseUrl);
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}

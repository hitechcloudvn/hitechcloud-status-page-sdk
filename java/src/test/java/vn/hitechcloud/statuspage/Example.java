// Example (not a test): credentials come from HITECHCLOUD_STATUS_PAGE_KEY.
package vn.hitechcloud.statuspage;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        StatusPageClient client = StatusPageClient.fromEnvironment();
        try {
            System.out.println("Client ready: " + client.transport().getBaseUrl());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}

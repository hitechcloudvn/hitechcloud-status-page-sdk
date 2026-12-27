// Example: credentials come from HITECHCLOUD_STATUS_PAGE_KEY.
// Run: swift run HiTechCloudStatusPageExample
import Foundation
import HiTechCloudStatusPage

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try StatusPage()
            print("Client ready: \(client.transport.baseURL)")
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}

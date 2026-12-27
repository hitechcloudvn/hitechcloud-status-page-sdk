// Example: credentials come from HITECHCLOUD_STATUS_PAGE_KEY.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-status-page-kotlin:0.2.1.
package vn.hitechcloud.kotlin.statuspage.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.statuspage.ApiException
import vn.hitechcloud.kotlin.statuspage.StatusPage

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = StatusPage()
        try {
            println("Client ready: ${client.transport.baseUrl}")
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}

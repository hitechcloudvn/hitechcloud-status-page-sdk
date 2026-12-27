// Example: credentials come from HITECHCLOUD_STATUS_PAGE_KEY.
package main

import (
	"context"
	"fmt"
	"log"

	statuspage "github.com/hitechcloudvn/hitechcloud-status-page-sdk/go"
)

func main() {
	client, err := statuspage.NewClient(statuspage.Options{})
	if err != nil {
		log.Fatal(err)
	}
	_ = context.Background()
	fmt.Println("client ready:", client.Transport.BaseURL)
}

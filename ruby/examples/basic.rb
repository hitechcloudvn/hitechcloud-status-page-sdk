# frozen_string_literal: true

# Credentials come from HITECHCLOUD_STATUS_PAGE_KEY.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/status_page"

client = HiTechCloudStatusPage::Client.new
puts "client ready: #{client.transport.base_url}"

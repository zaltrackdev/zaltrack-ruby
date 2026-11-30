# frozen_string_literal: true

require "zaltrack"

client = ZalTrack::Client.new # reads ZALTRACK_API_KEY
begin
  response = client.request("GET", "/account")
  puts response.data if response.json?
rescue ZalTrack::APIError => e
  warn "HTTP #{e.status}: #{e.message}"
end

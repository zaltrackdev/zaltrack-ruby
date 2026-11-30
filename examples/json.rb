# frozen_string_literal: true

require "json"
require "zaltrack"

client = ZalTrack::Client.new # reads ZALTRACK_API_KEY
response = client.search_zalando(query: "nike trainers")
puts JSON.pretty_generate(response.data)

# frozen_string_literal: true

require_relative "lib/zaltrack/version"

Gem::Specification.new do |spec|
  spec.name = "zaltrack"
  spec.version = ZalTrack::VERSION
  spec.authors = ["ZalTrack"]
  spec.email = ["contact@zaltrack.dev"]

  spec.summary = "Official Ruby SDK for the ZalTrack Zalando price tracking API."
  spec.description = "Track Zalando prices and products with a scheduled watchlist, price history and alerts."
  spec.homepage = "https://www.zaltrack.dev"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.1"

  spec.metadata = {
    "bug_tracker_uri" => "https://github.com/zaltrackdev/zaltrack-ruby/issues",
    "documentation_uri" => "https://www.zaltrack.dev/docs",
    "homepage_uri" => spec.homepage,
    "rubygems_mfa_required" => "true",
    "source_code_uri" => "https://github.com/zaltrackdev/zaltrack-ruby"
  }

  spec.files = Dir["LICENSE", "README.md", "examples/**/*", "lib/**/*.rb", "sig/**/*.rbs"]
  spec.require_paths = ["lib"]
end

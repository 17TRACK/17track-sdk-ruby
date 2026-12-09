# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = "17track"
  spec.version = "2.4.0"
  spec.summary = "Official Ruby SDK for the 17TRACK API"
  spec.description = "Official 17TRACK API SDK covering Tracking API v2.4 (3,645+ carriers) and Air Cargo API 2.0 (IATA AWB)."
  spec.authors = ["17TRACK"]
  spec.email = ["develop@17track.net"]
  spec.homepage = "https://api.17track.net/en/doc"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 2.6.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/17TRACK/17track-sdk-ruby"
  spec.metadata["changelog_uri"] = "https://github.com/17TRACK/17track-sdk-ruby/blob/main/CHANGELOG.md"
  spec.metadata["documentation_uri"] = "https://api.17track.net/en/doc"
  spec.metadata["bug_tracker_uri"] = "https://github.com/17TRACK/17track-sdk-ruby/issues"

  spec.files = Dir["lib/**/*.rb", "README.md", "README.zh-CN.md", "LICENSE", "*.gemspec"]
  spec.require_paths = ["lib"]
end

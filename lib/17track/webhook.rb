# frozen_string_literal: true

require "digest"
require "openssl"

module API17Track
  # 17TRACK Webhook SHA-256 signature verification helper.
  module Webhook
    # Verify a 17TRACK webhook "sign" header in constant time.
    # Formula: sha256("#{raw_body}/#{secret_key}") (lowercase hex).
    def self.verify(raw_body, signature, secret_key)
      return false if raw_body.nil? || signature.nil? || secret_key.nil? || secret_key.empty?

      sig = signature.to_s.strip.downcase
      return false unless sig.bytesize == 64 && sig.match?(/\A[0-9a-f]{64}\z/)

      expected = Digest::SHA256.hexdigest("#{raw_body}/#{secret_key}")
      OpenSSL.fixed_length_secure_compare(expected, sig)
    end
  end
end

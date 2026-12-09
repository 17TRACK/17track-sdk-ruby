require_relative "test_helper"

class TestQuota < Minitest::Test
  include TestHelper

  def test_method_get
    client = build_client
    result = client.quota.get
    refute_nil(result)
  end
end

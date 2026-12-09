require_relative "test_helper"

class TestTracking < Minitest::Test
  include TestHelper

  def test_method_list
    client = build_client
    result = client.tracking.list
    refute_nil(result)
  end

  def test_method_list_with_all_params
    client = build_client
    result = client.tracking.list(number: "x", carrier: 0, data_origin: "Api", package_status: "NotFound", register_time_from: "x", register_time_to: "x", tracking_status: "Tracking", sync_status: true, track_time_from: "x", track_time_to: "x", push_time_from: "x", push_time_to: "x", push_status: "NotPushed", push_status_code: 0, stop_track_time_from: "x", stop_track_time_to: "x", page_no: 0, order_by: "RegisterTimeAsc")
    refute_nil(result)
  end

  def test_method_delete
    client = build_client
    result = client.tracking.delete([{ "number" => "x" }])
    refute_nil(result)
  end

  def test_method_change_carrier
    client = build_client
    result = client.tracking.change_carrier([{ "number" => "x", "carrier_new" => 0 }])
    refute_nil(result)
  end

  def test_method_change_info
    client = build_client
    result = client.tracking.change_info([{ "number" => "x", "items" => {} }])
    refute_nil(result)
  end

  def test_method_get_info
    client = build_client
    result = client.tracking.get_info([{ "number" => "x" }])
    refute_nil(result)
  end

  def test_method_get_real_time_info
    client = build_client
    result = client.tracking.get_real_time_info([{ "number" => "x" }])
    refute_nil(result)
  end

  def test_method_push
    client = build_client
    result = client.tracking.push([{ "number" => "x" }])
    refute_nil(result)
  end

  def test_method_register
    client = build_client
    result = client.tracking.register([{ "number" => "x" }])
    refute_nil(result)
  end

  def test_method_retrack
    client = build_client
    result = client.tracking.retrack([{ "number" => "x" }])
    refute_nil(result)
  end

  def test_method_stop
    client = build_client
    result = client.tracking.stop([{ "number" => "x" }])
    refute_nil(result)
  end
end

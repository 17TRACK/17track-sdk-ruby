require_relative "test_helper"

class TestAirCargo < Minitest::Test
  include TestHelper

  def test_method_list
    client = build_client
    result = client.air_cargo.list
    refute_nil(result)
  end

  def test_method_list_with_all_params
    client = build_client
    result = client.air_cargo.list(number: "x", icao: "x", register_time_from: "x", register_time_to: "x", track_time_from: "x", track_time_to: "x", tracking_status: "Tracking", push_time_from: "x", push_time_to: "x", push_status: "NotPushed", stop_track_time_from: "x", stop_track_time_to: "x", package_status: "NotFound", order_by: "RegisterTimeAsc", page_no: 0)
    refute_nil(result)
  end

  def test_method_delete
    client = build_client
    result = client.air_cargo.delete([{ "number" => "x" }])
    refute_nil(result)
  end

  def test_method_get_info
    client = build_client
    result = client.air_cargo.get_info([{ "number" => "x" }])
    refute_nil(result)
  end

  def test_method_push
    client = build_client
    result = client.air_cargo.push([{ "number" => "x" }])
    refute_nil(result)
  end

  def test_method_register
    client = build_client
    result = client.air_cargo.register([{ "number" => "x" }])
    refute_nil(result)
  end

  def test_method_retrack
    client = build_client
    result = client.air_cargo.retrack([{ "number" => "x" }])
    refute_nil(result)
  end

  def test_method_stop
    client = build_client
    result = client.air_cargo.stop([{ "number" => "x" }])
    refute_nil(result)
  end
end

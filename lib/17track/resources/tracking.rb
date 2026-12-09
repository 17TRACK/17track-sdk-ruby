module API17Track
  module Resources
    class Tracking
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # Search registered tracking numbers in v1 by carrier, integer package_state, push_state, tracking_state, and UTC time windows. Returns compact keys (`w1`, `w2`, `b`, `c`, `e`, `rt`, `tt`, `pt`, `ps`, `st`, `sr`, `ir`, `ts`, `mc`, `tag`).
      #
      # @param number [String]
      # @param carrier [Integer]
      # @param register_time_from [String]
      # @param register_time_to [String]
      # @param tracking_time_from [String]
      # @param tracking_time_to [String]
      # @param push_time_from [String]
      # @param push_time_to [String]
      # @param push_state [Models::TrackListQueryV1PushState]
      # @param stop_time_from [String]
      # @param stop_time_to [String]
      # @param package_state [Models::TrackInfoResponseV1DataAcceptedItemTrackE]
      # @param tracking_state [Models::TrackListQueryV1TrackingState]
      # @param page_no [Integer]
      # @return [Models::TrackListResponseV1]
      def list(number: nil, carrier: nil, register_time_from: nil, register_time_to: nil, tracking_time_from: nil, tracking_time_to: nil, push_time_from: nil, push_time_to: nil, push_state: nil, stop_time_from: nil, stop_time_to: nil, package_state: nil, tracking_state: nil, page_no: nil)
        response = @transport.request(
          method: :post,
          path: "/gettracklist",
          body: { "number" => number, "carrier" => carrier, "register_time_from" => register_time_from, "register_time_to" => register_time_to, "tracking_time_from" => tracking_time_from, "tracking_time_to" => tracking_time_to, "push_time_from" => push_time_from, "push_time_to" => push_time_to, "push_state" => push_state, "stop_time_from" => stop_time_from, "stop_time_to" => stop_time_to, "package_state" => package_state, "tracking_state" => tracking_state, "page_no" => page_no }
        )
        API17Track::Models::TrackListResponseV1.decode(response)
      end

      # Delete registered tracking numbers from your account in v1.
      #
      # @return [Models::BatchResponseV1]
      def delete(body)
        response = @transport.request(
          method: :post,
          path: "/deleteTrack",
          body: body
        )
        API17Track::Models::BatchResponseV1.decode(response)
      end

      # Change the primary or last-mile carrier code for up to 40 registered tracking numbers in v1.
      #
      # @return [Models::BatchResponseV1]
      def change_carrier(body)
        response = @transport.request(
          method: :post,
          path: "/changecarrier",
          body: body
        )
        API17Track::Models::BatchResponseV1.decode(response)
      end

      # Modify supplementary tracking info (`tag` and `param`) for a registered tracking number in v1. Note: v1 /changeinfo accepts a single JSON object.
      #
      # @param number [String]
      # @param carrier [Integer]
      # @param items [Models::ChangeInfoItemV1Items]
      # @return [Models::BatchResponseV1]
      def change_info(number:, carrier: nil, items:)
        response = @transport.request(
          method: :post,
          path: "/changeinfo",
          body: { "number" => number, "carrier" => carrier, "items" => items }
        )
        API17Track::Models::BatchResponseV1.decode(response)
      end

      # Retrieve legacy v1 compact tracking information (`w1`, `w2`, `b`, `c`, `e`, `f`, `z0`, `z1`, `z2`, `z9`, `ygt*`, `ylt*`, `is*`, `ln*`, `hs`, `yt`, `zex`) for up to 40 registered tracking numbers.
      #
      # @return [Models::TrackInfoResponseV1]
      def get_info(body)
        response = @transport.request(
          method: :post,
          path: "/gettrackinfo",
          body: body
        )
        API17Track::Models::TrackInfoResponseV1.decode(response)
      end

      # Queue up to 40 registered tracking numbers for manual webhook push delivery in Tracking API v1.
      #
      # @return [Models::BatchResponseV1]
      def push(body)
        response = @transport.request(
          method: :post,
          path: "/push",
          body: body
        )
        API17Track::Models::BatchResponseV1.decode(response)
      end

      # Submit up to 40 tracking numbers per batch for automatic tracking in Tracking API v1 (deprecated; migrate to v2.4).
      #
      # @return [Models::RegisterResponseV1]
      def register(body)
        response = @transport.request(
          method: :post,
          path: "/register",
          body: body
        )
        API17Track::Models::RegisterResponseV1.decode(response)
      end

      # Reactivate automatic tracking for up to 40 stopped tracking numbers in v1 (each number can be re-tracked once).
      #
      # @return [Models::BatchResponseV1]
      def retrack(body)
        response = @transport.request(
          method: :post,
          path: "/retrack",
          body: body
        )
        API17Track::Models::BatchResponseV1.decode(response)
      end

      # Stop automatic tracking for up to 40 tracking numbers in v1.
      #
      # @return [Models::BatchResponseV1]
      def stop(body)
        response = @transport.request(
          method: :post,
          path: "/stoptrack",
          body: body
        )
        API17Track::Models::BatchResponseV1.decode(response)
      end
    end
  end
end

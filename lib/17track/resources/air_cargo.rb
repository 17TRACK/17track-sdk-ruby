module API17Track
  module Resources
    class AirCargo
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # Query registered Air Waybills (1 page per call, 40 records per page) filtered by number, airline ICAO code, package status, auto-tracking status, push status, and timestamps. Does not initiate a new airline fetch.
      #
      # @param number [String]
      # @param icao [String]
      # @param register_time_from [String]
      # @param register_time_to [String]
      # @param track_time_from [String]
      # @param track_time_to [String]
      # @param tracking_status [Models::TrackListQueryTrackingStatus]
      # @param push_time_from [String]
      # @param push_time_to [String]
      # @param push_status [Models::TrackListQueryPushStatus]
      # @param stop_track_time_from [String]
      # @param stop_track_time_to [String]
      # @param package_status [Models::AwbTrackListQueryPackageStatus]
      # @param order_by [Models::TrackListQueryOrderBy]
      # @param page_no [Integer]
      # @return [Models::AwbTrackListResponse]
      def list(number: nil, icao: nil, register_time_from: nil, register_time_to: nil, track_time_from: nil, track_time_to: nil, tracking_status: nil, push_time_from: nil, push_time_to: nil, push_status: nil, stop_track_time_from: nil, stop_track_time_to: nil, package_status: nil, order_by: nil, page_no: nil)
        response = @transport.request(
          method: :post,
          path: "/awb/v2/gettracklist",
          body: { "number" => number, "icao" => icao, "register_time_from" => register_time_from, "register_time_to" => register_time_to, "track_time_from" => track_time_from, "track_time_to" => track_time_to, "tracking_status" => tracking_status, "push_time_from" => push_time_from, "push_time_to" => push_time_to, "push_status" => push_status, "stop_track_time_from" => stop_track_time_from, "stop_track_time_to" => stop_track_time_to, "package_status" => package_status, "order_by" => order_by, "page_no" => page_no }
        )
        API17Track::Models::AwbTrackListResponse.decode(response)
      end

      # Delete up to 40 registered Air Waybill numbers. Deleted waybills stop tracking and no longer trigger push notifications.
      #
      # @return [Models::AwbBatchResponse]
      def delete(body)
        response = @transport.request(
          method: :post,
          path: "/awb/v2/deletetrack",
          body: body
        )
        API17Track::Models::AwbBatchResponse.decode(response)
      end

      # Retrieve complete Air Waybill details including active latest flight, airport routes, basic AWB info, flight transport legs (`std`/`sta`/`etd`/`eta`/`atd`/`ata`/`utd`/`uta`), and airline cargo tracking events for up to 40 AWB numbers. Does not start a new query.
      #
      # @return [Models::AwbTrackInfoResponse]
      def get_info(body)
        response = @transport.request(
          method: :post,
          path: "/awb/v2/gettrackinfo",
          body: body
        )
        API17Track::Models::AwbTrackInfoResponse.decode(response)
      end

      # Trigger an immediate `AWB_UPDATED` webhook push to your configured endpoint for up to 40 Air Waybill numbers.
      #
      # @return [Models::AwbBatchResponse]
      def push(body)
        response = @transport.request(
          method: :post,
          path: "/awb/v2/push",
          body: body
        )
        API17Track::Models::AwbBatchResponse.decode(response)
      end

      # Register up to 40 Air Waybill numbers (`3 digits + hyphen + 8 digits`, e.g. `172-56846414`) in 17TRACK's automatic tracking system. Airline is resolved automatically from the 3-digit IATA prefix.
      #
      # @return [Models::AwbBatchResponse]
      def register(body)
        response = @transport.request(
          method: :post,
          path: "/awb/v2/register",
          body: body
        )
        API17Track::Models::AwbBatchResponse.decode(response)
      end

      # Reactivate automatic airline tracking for up to 40 stopped Air Waybill numbers. Each waybill can only be reactivated once.
      #
      # @return [Models::AwbBatchResponse]
      def retrack(body)
        response = @transport.request(
          method: :post,
          path: "/awb/v2/retrack",
          body: body
        )
        API17Track::Models::AwbBatchResponse.decode(response)
      end

      # Stop automatic airline tracking and webhook notifications for up to 40 Air Waybill numbers. Stopped waybills can be reactivated once via /retrack.
      #
      # @return [Models::AwbBatchResponse]
      def stop(body)
        response = @transport.request(
          method: :post,
          path: "/awb/v2/stoptrack",
          body: body
        )
        API17Track::Models::AwbBatchResponse.decode(response)
      end
    end
  end
end

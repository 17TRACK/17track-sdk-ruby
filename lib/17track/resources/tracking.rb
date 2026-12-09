module API17Track
  module Resources
    class Tracking
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # Query registered tracking numbers filtered by number list (up to 200 comma-separated), carrier, upload source, package status, tracking status, push status, and UTC time windows. Returns 1 page of up to 40 records; does not initiate a carrier fetch.
      #
      # @param number [String]
      # @param carrier [Integer]
      # @param data_origin [Models::TrackListQueryDataOrigin]
      # @param package_status [Models::LatestStatusStatus]
      # @param register_time_from [String]
      # @param register_time_to [String]
      # @param tracking_status [Models::TrackListQueryTrackingStatus]
      # @param sync_status [Boolean]
      # @param track_time_from [String]
      # @param track_time_to [String]
      # @param push_time_from [String]
      # @param push_time_to [String]
      # @param push_status [Models::TrackListQueryPushStatus]
      # @param push_status_code [Integer]
      # @param stop_track_time_from [String]
      # @param stop_track_time_to [String]
      # @param page_no [Integer]
      # @param order_by [Models::TrackListQueryOrderBy]
      # @return [Models::TrackListResponse]
      def list(number: nil, carrier: nil, data_origin: nil, package_status: nil, register_time_from: nil, register_time_to: nil, tracking_status: nil, sync_status: nil, track_time_from: nil, track_time_to: nil, push_time_from: nil, push_time_to: nil, push_status: nil, push_status_code: nil, stop_track_time_from: nil, stop_track_time_to: nil, page_no: nil, order_by: nil)
        response = @transport.request(
          method: :post,
          path: "/gettracklist",
          body: { "number" => number, "carrier" => carrier, "data_origin" => data_origin, "package_status" => package_status, "register_time_from" => register_time_from, "register_time_to" => register_time_to, "tracking_status" => tracking_status, "sync_status" => sync_status, "track_time_from" => track_time_from, "track_time_to" => track_time_to, "push_time_from" => push_time_from, "push_time_to" => push_time_to, "push_status" => push_status, "push_status_code" => push_status_code, "stop_track_time_from" => stop_track_time_from, "stop_track_time_to" => stop_track_time_to, "page_no" => page_no, "order_by" => order_by }
        )
        API17Track::Models::TrackListResponse.decode(response)
      end

      # Permanently delete up to 40 registered tracking numbers from your account. Deletion cannot be undone; re-registering a deleted number consumes a new quota.
      #
      # @return [Models::BatchOperationResponse]
      def delete(body)
        response = @transport.request(
          method: :post,
          path: "/deletetrack",
          body: body
        )
        API17Track::Models::BatchOperationResponse.decode(response)
      end

      # Reassign the primary or last-mile carrier code for up to 40 actively tracked shipments. Each tracking number may change carriers at most 5 times.
      #
      # @return [Models::ChangeCarrierResponse]
      def change_carrier(body)
        response = @transport.request(
          method: :post,
          path: "/changecarrier",
          body: body
        )
        API17Track::Models::ChangeCarrierResponse.decode(response)
      end

      # Update attached registration metadata (tag, additional tracking fields, lang, translation_mode, remark, order_no, order_time) for up to 40 registered tracking numbers.
      #
      # @return [Models::BatchOperationResponse]
      def change_info(body)
        response = @transport.request(
          method: :post,
          path: "/changeinfo",
          body: body
        )
        API17Track::Models::BatchOperationResponse.decode(response)
      end

      # Retrieve the latest standardized status, 9-stage milestone timeline, shipping addresses, timeliness metrics, misc parcel info, and full carrier event history for up to 40 registered tracking numbers. Does not initiate a new carrier fetch.
      #
      # @return [Models::TrackInfoResponse]
      def get_info(body)
        response = @transport.request(
          method: :post,
          path: "/gettrackinfo",
          body: body
        )
        API17Track::Models::TrackInfoResponse.decode(response)
      end

      # Synchronously query tracking details for 1 tracking number per request (maximum timeout: 30 seconds). Unregistered numbers are not saved to your account; registered numbers trigger a webhook if tracking data changes. Supports cacheLevel=0 (Standard, 3h cache, default, 1 quota) and cacheLevel=1 (Instant, live carrier fetch, 10 quotas). Unsupported carriers: USPS (21051), Royal Mail (11031), Australia Post (1151), Direct Freight Express (101066), DHL eCommerce US (7047), and DHL Global Forwarding (100766).
      #
      # @return [Models::TrackInfoResponse]
      def get_real_time_info(body)
        response = @transport.request(
          method: :post,
          path: "/getRealTimeTrackInfo",
          body: body
        )
        API17Track::Models::TrackInfoResponse.decode(response)
      end

      # Queue up to 40 registered tracking numbers for manual webhook delivery through the universal push scheduler.
      #
      # @return [Models::BatchOperationResponse]
      def push(body)
        response = @transport.request(
          method: :post,
          path: "/push",
          body: body
        )
        API17Track::Models::BatchOperationResponse.decode(response)
      end

      # Submit up to 40 tracking numbers per batch (~400,000 numbers/hour capacity) for automated background tracking. Pass all known additional fields (destination postal code, ship date, etc.) and 17TRACK automatically selects what each carrier requires.
      #
      # @return [Models::RegisterResponse]
      def register(body)
        response = @transport.request(
          method: :post,
          path: "/register",
          body: body
        )
        API17Track::Models::RegisterResponse.decode(response)
      end

      # Restart automatic background tracking for up to 40 stopped tracking numbers. Each tracking number can only be restarted once.
      #
      # @return [Models::BatchOperationResponse]
      def retrack(body)
        response = @transport.request(
          method: :post,
          path: "/retrack",
          body: body
        )
        API17Track::Models::BatchOperationResponse.decode(response)
      end

      # Stop automatic background tracking and webhook notifications for up to 40 actively tracked shipments. Opposite of /retrack.
      #
      # @return [Models::BatchOperationResponse]
      def stop(body)
        response = @transport.request(
          method: :post,
          path: "/stoptrack",
          body: body
        )
        API17Track::Models::BatchOperationResponse.decode(response)
      end
    end
  end
end

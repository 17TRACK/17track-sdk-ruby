module API17Track
  module Resources
    class Quota
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # Query total quota, used quota, remaining quota, today's usage, daily quota limit, and free email quota for the authenticated 17TRACK API key. No request parameters required.
      #
      # @return [Models::QuotaResponse]
      def get
        response = @transport.request(
          method: :post,
          path: "/getquota"
        )
        API17Track::Models::QuotaResponse.decode(response)
      end
    end
  end
end

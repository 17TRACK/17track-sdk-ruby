module API17Track
  # Client is the 17TRACK API client.
  class Client
    attr_reader :tracking

    def initialize(api_key: nil, base_url: nil, timeout: nil, max_retries: nil)
      api_key = ENV["17TRACK_API_KEY"] if api_key.nil?
      @transport = API17Track::Transport.new(api_key: api_key, base_url: base_url, timeout: timeout, max_retries: max_retries)
      @tracking = API17Track::Resources::Tracking.new(@transport)
    end
  end
end

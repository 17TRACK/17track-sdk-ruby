module API17Track
  module Models
    RegisterItem = Struct.new(:number, :lang, :translation_mode, :email, :order_no, :order_time, :carrier, :final_carrier, :auto_detection, :origin_country, :ship_date, :destination_postal_code, :destination_country, :destination_city, :shipper, :consignee, :phone_number_last_4, :phone_number, :cpf_or_cnpj, :special_tracking_info, :tag, :remark, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          lang: (value.key?(:lang) ? value[:lang] : value["lang"]),
          translation_mode: (value.key?(:translation_mode) ? value[:translation_mode] : value["translation_mode"]),
          email: (value.key?(:email) ? value[:email] : value["email"]),
          order_no: (value.key?(:order_no) ? value[:order_no] : value["order_no"]),
          order_time: (value.key?(:order_time) ? value[:order_time] : value["order_time"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"]),
          final_carrier: (value.key?(:final_carrier) ? value[:final_carrier] : value["final_carrier"]),
          auto_detection: (value.key?(:auto_detection) ? value[:auto_detection] : value["auto_detection"]),
          origin_country: (value.key?(:origin_country) ? value[:origin_country] : value["origin_country"]),
          ship_date: (value.key?(:ship_date) ? value[:ship_date] : value["ship_date"]),
          destination_postal_code: (value.key?(:destination_postal_code) ? value[:destination_postal_code] : value["destination_postal_code"]),
          destination_country: (value.key?(:destination_country) ? value[:destination_country] : value["destination_country"]),
          destination_city: (value.key?(:destination_city) ? value[:destination_city] : value["destination_city"]),
          shipper: (value.key?(:shipper) ? value[:shipper] : value["shipper"]),
          consignee: (value.key?(:consignee) ? value[:consignee] : value["consignee"]),
          phone_number_last_4: (value.key?(:phone_number_last_4) ? value[:phone_number_last_4] : value["phone_number_last_4"]),
          phone_number: (value.key?(:phone_number) ? value[:phone_number] : value["phone_number"]),
          cpf_or_cnpj: (value.key?(:cpf_or_cnpj) ? value[:cpf_or_cnpj] : value["cpf_or_cnpj"]),
          special_tracking_info: SpecialTrackingInfo.decode((value.key?(:special_tracking_info) ? value[:special_tracking_info] : value["special_tracking_info"])),
          tag: (value.key?(:tag) ? value[:tag] : value["tag"]),
          remark: (value.key?(:remark) ? value[:remark] : value["remark"])
        )
      end
    end

    # Fallback behavior when lang is not officially supported by the carrier: Denied (fail registration), UseDefaultLang (default, use carrier default language), or UseThirdPartyServices (use 3rd-party translation; consumes 1 extra quota upon first successful translation per number and language).
    module RegisterItemTranslationMode
      DENIED = "Denied"
      USE_DEFAULT_LANG = "UseDefaultLang"
      USE_THIRD_PARTY_SERVICES = "UseThirdPartyServices"
    end

    # Carrier-specific query channel selector and value required by certain carriers with multiple lookup modes.
    SpecialTrackingInfo = Struct.new(:number_type, :parameter, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number_type: (value.key?(:number_type) ? value[:number_type] : value["number_type"]),
          parameter: (value.key?(:parameter) ? value[:parameter] : value["parameter"])
        )
      end
    end

    RegisterResponse = Struct.new(:code, :data, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          code: (value.key?(:code) ? value[:code] : value["code"]),
          data: RegisterResponseData.decode((value.key?(:data) ? value[:data] : value["data"]))
        )
      end
    end

    RegisterResponseData = Struct.new(:accepted, :rejected, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          accepted: (v = (value.key?(:accepted) ? value[:accepted] : value["accepted"]); v.is_a?(Array) ? v.map { |item| AcceptedItem.decode(item) } : v),
          rejected: (v = (value.key?(:rejected) ? value[:rejected] : value["rejected"]); v.is_a?(Array) ? v.map { |item| RejectedItem.decode(item) } : v)
        )
      end
    end

    AcceptedItem = Struct.new(:origin, :number, :carrier, :tag, :email, :lang, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          origin: (value.key?(:origin) ? value[:origin] : value["origin"]),
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"]),
          tag: (value.key?(:tag) ? value[:tag] : value["tag"]),
          email: (value.key?(:email) ? value[:email] : value["email"]),
          lang: (value.key?(:lang) ? value[:lang] : value["lang"])
        )
      end
    end

    RejectedItem = Struct.new(:number, :carrier, :error, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"]),
          error: ErrorDetail.decode((value.key?(:error) ? value[:error] : value["error"]))
        )
      end
    end

    ErrorDetail = Struct.new(:code, :message, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          code: (value.key?(:code) ? value[:code] : value["code"]),
          message: (value.key?(:message) ? value[:message] : value["message"])
        )
      end
    end

    TrackNumberRef = Struct.new(:number, :carrier, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"])
        )
      end
    end

    TrackInfoResponse = Struct.new(:code, :data, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          code: (value.key?(:code) ? value[:code] : value["code"]),
          data: TrackInfoResponseData.decode((value.key?(:data) ? value[:data] : value["data"]))
        )
      end
    end

    TrackInfoResponseData = Struct.new(:accepted, :rejected, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          accepted: (v = (value.key?(:accepted) ? value[:accepted] : value["accepted"]); v.is_a?(Array) ? v.map { |item| TrackInfoDetail.decode(item) } : v),
          rejected: (v = (value.key?(:rejected) ? value[:rejected] : value["rejected"]); v.is_a?(Array) ? v.map { |item| RejectedItem.decode(item) } : v)
        )
      end
    end

    TrackInfoDetail = Struct.new(:number, :carrier, :param, :lang, :origin_country, :ship_date, :destination_postal_code, :destination_country, :destination_city, :shipper, :consignee, :phone_number_last_4, :phone_number, :cpf_or_cnpj, :special_tracking_info, :tag, :track_info, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"]),
          param: (value.key?(:param) ? value[:param] : value["param"]),
          lang: (value.key?(:lang) ? value[:lang] : value["lang"]),
          origin_country: (value.key?(:origin_country) ? value[:origin_country] : value["origin_country"]),
          ship_date: (value.key?(:ship_date) ? value[:ship_date] : value["ship_date"]),
          destination_postal_code: (value.key?(:destination_postal_code) ? value[:destination_postal_code] : value["destination_postal_code"]),
          destination_country: (value.key?(:destination_country) ? value[:destination_country] : value["destination_country"]),
          destination_city: (value.key?(:destination_city) ? value[:destination_city] : value["destination_city"]),
          shipper: (value.key?(:shipper) ? value[:shipper] : value["shipper"]),
          consignee: (value.key?(:consignee) ? value[:consignee] : value["consignee"]),
          phone_number_last_4: (value.key?(:phone_number_last_4) ? value[:phone_number_last_4] : value["phone_number_last_4"]),
          phone_number: (value.key?(:phone_number) ? value[:phone_number] : value["phone_number"]),
          cpf_or_cnpj: (value.key?(:cpf_or_cnpj) ? value[:cpf_or_cnpj] : value["cpf_or_cnpj"]),
          special_tracking_info: SpecialTrackingInfo.decode((value.key?(:special_tracking_info) ? value[:special_tracking_info] : value["special_tracking_info"])),
          tag: (value.key?(:tag) ? value[:tag] : value["tag"]),
          track_info: TrackInfoDetailTrackInfo.decode((value.key?(:track_info) ? value[:track_info] : value["track_info"]))
        )
      end
    end

    # Normalized shipment tracking payload.
    TrackInfoDetailTrackInfo = Struct.new(:shipping_info, :latest_status, :latest_event, :time_metrics, :milestone, :misc_info, :tracking, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          shipping_info: ShippingInfo.decode((value.key?(:shipping_info) ? value[:shipping_info] : value["shipping_info"])),
          latest_status: LatestStatus.decode((value.key?(:latest_status) ? value[:latest_status] : value["latest_status"])),
          latest_event: TrackEvent.decode((value.key?(:latest_event) ? value[:latest_event] : value["latest_event"])),
          time_metrics: TimeMetrics.decode((value.key?(:time_metrics) ? value[:time_metrics] : value["time_metrics"])),
          milestone: (v = (value.key?(:milestone) ? value[:milestone] : value["milestone"]); v.is_a?(Array) ? v.map { |item| MilestoneItem.decode(item) } : v),
          misc_info: MiscInfo.decode((value.key?(:misc_info) ? value[:misc_info] : value["misc_info"])),
          tracking: TrackInfoDetailTrackInfoTracking.decode((value.key?(:tracking) ? value[:tracking] : value["tracking"]))
        )
      end
    end

    # Origin and destination location details.
    ShippingInfo = Struct.new(:shipper_address, :recipient_address, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          shipper_address: AddressInfo.decode((value.key?(:shipper_address) ? value[:shipper_address] : value["shipper_address"])),
          recipient_address: AddressInfo.decode((value.key?(:recipient_address) ? value[:recipient_address] : value["recipient_address"]))
        )
      end
    end

    AddressInfo = Struct.new(:country, :state, :city, :street, :postal_code, :coordinates, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          country: (value.key?(:country) ? value[:country] : value["country"]),
          state: (value.key?(:state) ? value[:state] : value["state"]),
          city: (value.key?(:city) ? value[:city] : value["city"]),
          street: (value.key?(:street) ? value[:street] : value["street"]),
          postal_code: (value.key?(:postal_code) ? value[:postal_code] : value["postal_code"]),
          coordinates: GeoCoordinates.decode((value.key?(:coordinates) ? value[:coordinates] : value["coordinates"]))
        )
      end
    end

    GeoCoordinates = Struct.new(:longitude, :latitude, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          longitude: (value.key?(:longitude) ? value[:longitude] : value["longitude"]),
          latitude: (value.key?(:latitude) ? value[:latitude] : value["latitude"])
        )
      end
    end

    # Latest standardized package status and sub-status.
    LatestStatus = Struct.new(:status, :sub_status, :sub_status_descr, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          status: (value.key?(:status) ? value[:status] : value["status"]),
          sub_status: (value.key?(:sub_status) ? value[:sub_status] : value["sub_status"]),
          sub_status_descr: (value.key?(:sub_status_descr) ? value[:sub_status_descr] : value["sub_status_descr"])
        )
      end
    end

    # Standardized main package status (9 enum values).
    module LatestStatusStatus
      NOT_FOUND = "NotFound"
      INFO_RECEIVED = "InfoReceived"
      IN_TRANSIT = "InTransit"
      EXPIRED = "Expired"
      AVAILABLE_FOR_PICKUP = "AvailableForPickup"
      OUT_FOR_DELIVERY = "OutForDelivery"
      DELIVERY_FAILURE = "DeliveryFailure"
      DELIVERED = "Delivered"
      EXCEPTION = "Exception"
    end

    # Granular package sub-status explaining the current main status.
    module LatestStatusSubStatus
      NOT_FOUND_OTHER = "NotFound_Other"
      NOT_FOUND_INVALID_CODE = "NotFound_InvalidCode"
      INFO_RECEIVED = "InfoReceived"
      IN_TRANSIT_PICKED_UP = "InTransit_PickedUp"
      IN_TRANSIT_OTHER = "InTransit_Other"
      IN_TRANSIT_DEPARTURE = "InTransit_Departure"
      IN_TRANSIT_ARRIVAL = "InTransit_Arrival"
      IN_TRANSIT_CUSTOMS_PROCESSING = "InTransit_CustomsProcessing"
      IN_TRANSIT_CUSTOMS_RELEASED = "InTransit_CustomsReleased"
      IN_TRANSIT_CUSTOMS_REQUIRING_INFORMATION = "InTransit_CustomsRequiringInformation"
      EXPIRED_OTHER = "Expired_Other"
      AVAILABLE_FOR_PICKUP_OTHER = "AvailableForPickup_Other"
      OUT_FOR_DELIVERY_OTHER = "OutForDelivery_Other"
      DELIVERY_FAILURE_OTHER = "DeliveryFailure_Other"
      DELIVERY_FAILURE_NO_BODY = "DeliveryFailure_NoBody"
      DELIVERY_FAILURE_SECURITY = "DeliveryFailure_Security"
      DELIVERY_FAILURE_REJECTED = "DeliveryFailure_Rejected"
      DELIVERY_FAILURE_INVALID_ADDRESS = "DeliveryFailure_InvalidAddress"
      DELIVERED_OTHER = "Delivered_Other"
      EXCEPTION_OTHER = "Exception_Other"
      EXCEPTION_RETURNING = "Exception_Returning"
      EXCEPTION_RETURNED = "Exception_Returned"
      EXCEPTION_NO_BODY = "Exception_NoBody"
      EXCEPTION_SECURITY = "Exception_Security"
      EXCEPTION_DAMAGE = "Exception_Damage"
      EXCEPTION_REJECTED = "Exception_Rejected"
      EXCEPTION_DELAYED = "Exception_Delayed"
      EXCEPTION_LOST = "Exception_Lost"
      EXCEPTION_DESTROYED = "Exception_Destroyed"
      EXCEPTION_CANCEL = "Exception_Cancel"
    end

    # Single carrier tracking event.
    TrackEvent = Struct.new(:time_iso, :time_utc, :time_raw, :description, :description_translation, :location, :stage, :sub_status, :address, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          time_iso: (value.key?(:time_iso) ? value[:time_iso] : value["time_iso"]),
          time_utc: (value.key?(:time_utc) ? value[:time_utc] : value["time_utc"]),
          time_raw: TimeRaw.decode((value.key?(:time_raw) ? value[:time_raw] : value["time_raw"])),
          description: (value.key?(:description) ? value[:description] : value["description"]),
          description_translation: DescriptionTranslation.decode((value.key?(:description_translation) ? value[:description_translation] : value["description_translation"])),
          location: (value.key?(:location) ? value[:location] : value["location"]),
          stage: (value.key?(:stage) ? value[:stage] : value["stage"]),
          sub_status: (value.key?(:sub_status) ? value[:sub_status] : value["sub_status"]),
          address: AddressInfo.decode((value.key?(:address) ? value[:address] : value["address"]))
        )
      end
    end

    # Original un-normalized date, time, and timezone provided by the carrier.
    TimeRaw = Struct.new(:date, :time, :timezone, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          date: (value.key?(:date) ? value[:date] : value["date"]),
          time: (value.key?(:time) ? value[:time] : value["time"]),
          timezone: (value.key?(:timezone) ? value[:timezone] : value["timezone"])
        )
      end
    end

    # Translated event description node.
    DescriptionTranslation = Struct.new(:lang, :description, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          lang: (value.key?(:lang) ? value[:lang] : value["lang"]),
          description: (value.key?(:description) ? value[:description] : value["description"])
        )
      end
    end

    # Transit timeliness metrics and estimated delivery window.
    TimeMetrics = Struct.new(:days_after_order, :days_of_transit, :days_of_transit_done, :days_after_last_update, :estimated_delivery_date, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          days_after_order: (value.key?(:days_after_order) ? value[:days_after_order] : value["days_after_order"]),
          days_of_transit: (value.key?(:days_of_transit) ? value[:days_of_transit] : value["days_of_transit"]),
          days_of_transit_done: (value.key?(:days_of_transit_done) ? value[:days_of_transit_done] : value["days_of_transit_done"]),
          days_after_last_update: (value.key?(:days_after_last_update) ? value[:days_after_last_update] : value["days_after_last_update"]),
          estimated_delivery_date: EstimatedDeliveryDate.decode((value.key?(:estimated_delivery_date) ? value[:estimated_delivery_date] : value["estimated_delivery_date"]))
        )
      end
    end

    # Estimated delivery date window.
    EstimatedDeliveryDate = Struct.new(:source, :from, :to, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          source: (value.key?(:source) ? value[:source] : value["source"]),
          from: (value.key?(:from) ? value[:from] : value["from"]),
          to: (value.key?(:to) ? value[:to] : value["to"])
        )
      end
    end

    # Key shipping lifecycle milestone node.
    MilestoneItem = Struct.new(:key_stage, :time_iso, :time_utc, :time_raw, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          key_stage: (value.key?(:key_stage) ? value[:key_stage] : value["key_stage"]),
          time_iso: (value.key?(:time_iso) ? value[:time_iso] : value["time_iso"]),
          time_utc: (value.key?(:time_utc) ? value[:time_utc] : value["time_utc"]),
          time_raw: TimeRaw.decode((value.key?(:time_raw) ? value[:time_raw] : value["time_raw"]))
        )
      end
    end

    # Milestone stage name (InfoReceived, PickedUp, Departure, Arrival, AvailableForPickup, OutForDelivery, Delivered, Returning, Returned).
    module MilestoneItemKeyStage
      INFO_RECEIVED = "InfoReceived"
      PICKED_UP = "PickedUp"
      DEPARTURE = "Departure"
      ARRIVAL = "Arrival"
      AVAILABLE_FOR_PICKUP = "AvailableForPickup"
      OUT_FOR_DELIVERY = "OutForDelivery"
      DELIVERED = "Delivered"
      RETURNING = "Returning"
      RETURNED = "Returned"
    end

    # Supplementary physical parcel metadata and last-mile carrier references.
    MiscInfo = Struct.new(:risk_factor, :service_type, :weight_raw, :weight_kg, :pieces, :dimensions, :customer_number, :reference_number, :local_number, :local_provider, :local_key, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          risk_factor: (value.key?(:risk_factor) ? value[:risk_factor] : value["risk_factor"]),
          service_type: (value.key?(:service_type) ? value[:service_type] : value["service_type"]),
          weight_raw: (value.key?(:weight_raw) ? value[:weight_raw] : value["weight_raw"]),
          weight_kg: (value.key?(:weight_kg) ? value[:weight_kg] : value["weight_kg"]),
          pieces: (value.key?(:pieces) ? value[:pieces] : value["pieces"]),
          dimensions: (value.key?(:dimensions) ? value[:dimensions] : value["dimensions"]),
          customer_number: (value.key?(:customer_number) ? value[:customer_number] : value["customer_number"]),
          reference_number: (value.key?(:reference_number) ? value[:reference_number] : value["reference_number"]),
          local_number: (value.key?(:local_number) ? value[:local_number] : value["local_number"]),
          local_provider: (value.key?(:local_provider) ? value[:local_provider] : value["local_provider"]),
          local_key: (value.key?(:local_key) ? value[:local_key] : value["local_key"])
        )
      end
    end

    # Carrier-level tracking records and event histories.
    TrackInfoDetailTrackInfoTracking = Struct.new(:providers_hash, :providers, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          providers_hash: (value.key?(:providers_hash) ? value[:providers_hash] : value["providers_hash"]),
          providers: (v = (value.key?(:providers) ? value[:providers] : value["providers"]); v.is_a?(Array) ? v.map { |item| ProviderTracking.decode(item) } : v)
        )
      end
    end

    # Carrier-specific tracking channel and event timeline.
    ProviderTracking = Struct.new(:provider, :service_type, :latest_sync_status, :latest_sync_time, :provider_lang, :provider_tips, :events_hash, :events, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          provider: ProviderMeta.decode((value.key?(:provider) ? value[:provider] : value["provider"])),
          service_type: (value.key?(:service_type) ? value[:service_type] : value["service_type"]),
          latest_sync_status: (value.key?(:latest_sync_status) ? value[:latest_sync_status] : value["latest_sync_status"]),
          latest_sync_time: (value.key?(:latest_sync_time) ? value[:latest_sync_time] : value["latest_sync_time"]),
          provider_lang: (value.key?(:provider_lang) ? value[:provider_lang] : value["provider_lang"]),
          provider_tips: (value.key?(:provider_tips) ? value[:provider_tips] : value["provider_tips"]),
          events_hash: (value.key?(:events_hash) ? value[:events_hash] : value["events_hash"]),
          events: (v = (value.key?(:events) ? value[:events] : value["events"]); v.is_a?(Array) ? v.map { |item| TrackEvent.decode(item) } : v)
        )
      end
    end

    # Carrier metadata.
    ProviderMeta = Struct.new(:key, :name, :alias_, :tel, :homepage, :country, keyword_init: true) do
      def self.wire_names
        { alias_: "alias" }
      end

      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          key: (value.key?(:key) ? value[:key] : value["key"]),
          name: (value.key?(:name) ? value[:name] : value["name"]),
          alias_: (value.key?(:alias_) ? value[:alias_] : (value.key?("alias".to_sym) ? value["alias".to_sym] : value["alias"])),
          tel: (value.key?(:tel) ? value[:tel] : value["tel"]),
          homepage: (value.key?(:homepage) ? value[:homepage] : value["homepage"]),
          country: (value.key?(:country) ? value[:country] : value["country"])
        )
      end
    end

    # Latest data synchronization status with the carrier (Success or Failure).
    module ProviderTrackingLatestSyncStatus
      SUCCESS = "Success"
      FAILURE = "Failure"
    end

    RealTimeTrackItem = Struct.new(:number, :carrier, :final_carrier, :origin_country, :ship_date, :destination_postal_code, :destination_country, :destination_city, :shipper, :consignee, :phone_number_last_4, :phone_number, :cpf_or_cnpj, :special_tracking_info, :cache_level, keyword_init: true) do
      def self.wire_names
        { cache_level: "cacheLevel" }
      end

      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"]),
          final_carrier: (value.key?(:final_carrier) ? value[:final_carrier] : value["final_carrier"]),
          origin_country: (value.key?(:origin_country) ? value[:origin_country] : value["origin_country"]),
          ship_date: (value.key?(:ship_date) ? value[:ship_date] : value["ship_date"]),
          destination_postal_code: (value.key?(:destination_postal_code) ? value[:destination_postal_code] : value["destination_postal_code"]),
          destination_country: (value.key?(:destination_country) ? value[:destination_country] : value["destination_country"]),
          destination_city: (value.key?(:destination_city) ? value[:destination_city] : value["destination_city"]),
          shipper: (value.key?(:shipper) ? value[:shipper] : value["shipper"]),
          consignee: (value.key?(:consignee) ? value[:consignee] : value["consignee"]),
          phone_number_last_4: (value.key?(:phone_number_last_4) ? value[:phone_number_last_4] : value["phone_number_last_4"]),
          phone_number: (value.key?(:phone_number) ? value[:phone_number] : value["phone_number"]),
          cpf_or_cnpj: (value.key?(:cpf_or_cnpj) ? value[:cpf_or_cnpj] : value["cpf_or_cnpj"]),
          special_tracking_info: SpecialTrackingInfo.decode((value.key?(:special_tracking_info) ? value[:special_tracking_info] : value["special_tracking_info"])),
          cache_level: (value.key?(:cache_level) ? value[:cache_level] : (value.key?("cacheLevel".to_sym) ? value["cacheLevel".to_sym] : value["cacheLevel"]))
        )
      end
    end

    TrackListQuery = Struct.new(:number, :carrier, :data_origin, :package_status, :register_time_from, :register_time_to, :tracking_status, :sync_status, :track_time_from, :track_time_to, :push_time_from, :push_time_to, :push_status, :push_status_code, :stop_track_time_from, :stop_track_time_to, :page_no, :order_by, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"]),
          data_origin: (value.key?(:data_origin) ? value[:data_origin] : value["data_origin"]),
          package_status: (value.key?(:package_status) ? value[:package_status] : value["package_status"]),
          register_time_from: (value.key?(:register_time_from) ? value[:register_time_from] : value["register_time_from"]),
          register_time_to: (value.key?(:register_time_to) ? value[:register_time_to] : value["register_time_to"]),
          tracking_status: (value.key?(:tracking_status) ? value[:tracking_status] : value["tracking_status"]),
          sync_status: (value.key?(:sync_status) ? value[:sync_status] : value["sync_status"]),
          track_time_from: (value.key?(:track_time_from) ? value[:track_time_from] : value["track_time_from"]),
          track_time_to: (value.key?(:track_time_to) ? value[:track_time_to] : value["track_time_to"]),
          push_time_from: (value.key?(:push_time_from) ? value[:push_time_from] : value["push_time_from"]),
          push_time_to: (value.key?(:push_time_to) ? value[:push_time_to] : value["push_time_to"]),
          push_status: (value.key?(:push_status) ? value[:push_status] : value["push_status"]),
          push_status_code: (value.key?(:push_status_code) ? value[:push_status_code] : value["push_status_code"]),
          stop_track_time_from: (value.key?(:stop_track_time_from) ? value[:stop_track_time_from] : value["stop_track_time_from"]),
          stop_track_time_to: (value.key?(:stop_track_time_to) ? value[:stop_track_time_to] : value["stop_track_time_to"]),
          page_no: (value.key?(:page_no) ? value[:page_no] : value["page_no"]),
          order_by: (value.key?(:order_by) ? value[:order_by] : value["order_by"])
        )
      end
    end

    # Filter by upload source (Api, Manual, or Import).
    module TrackListQueryDataOrigin
      API = "Api"
      MANUAL = "Manual"
      IMPORT = "Import"
    end

    # Filter by automatic tracking state (Tracking or Stopped).
    module TrackListQueryTrackingStatus
      TRACKING = "Tracking"
      STOPPED = "Stopped"
    end

    # Filter by webhook push status (NotPushed, Success, or Failure).
    module TrackListQueryPushStatus
      NOT_PUSHED = "NotPushed"
      SUCCESS = "Success"
      FAILURE = "Failure"
    end

    # Sort order for returned tracking records.
    module TrackListQueryOrderBy
      REGISTER_TIME_ASC = "RegisterTimeAsc"
      REGISTER_TIME_DESC = "RegisterTimeDesc"
      PUSH_TIME_ASC = "PushTimeAsc"
      PUSH_TIME_DESC = "PushTimeDesc"
      TRACK_TIME_ASC = "TrackTimeAsc"
      TRACK_TIME_DESC = "TrackTimeDesc"
    end

    TrackListResponse = Struct.new(:page, :code, :data, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          page: TrackListResponsePage.decode((value.key?(:page) ? value[:page] : value["page"])),
          code: (value.key?(:code) ? value[:code] : value["code"]),
          data: TrackListResponseData.decode((value.key?(:data) ? value[:data] : value["data"]))
        )
      end
    end

    # Pagination metadata.
    TrackListResponsePage = Struct.new(:data_total, :page_total, :page_no, :page_size, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          data_total: (value.key?(:data_total) ? value[:data_total] : value["data_total"]),
          page_total: (value.key?(:page_total) ? value[:page_total] : value["page_total"]),
          page_no: (value.key?(:page_no) ? value[:page_no] : value["page_no"]),
          page_size: (value.key?(:page_size) ? value[:page_size] : value["page_size"])
        )
      end
    end

    TrackListResponseData = Struct.new(:accepted, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          accepted: (v = (value.key?(:accepted) ? value[:accepted] : value["accepted"]); v.is_a?(Array) ? v.map { |item| TrackListItem.decode(item) } : v)
        )
      end
    end

    TrackListItem = Struct.new(:number, :param, :param_type, :origin_country, :ship_date, :destination_postal_code, :destination_country, :destination_city, :shipper, :consignee, :phone_number_last_4, :phone_number, :cpf_or_cnpj, :special_tracking_info, :data_origin, :carrier, :final_carrier, :package_status, :shipping_country, :recipient_country, :register_time, :tracking_status, :sync_status, :track_time, :push_time, :push_status, :push_status_code, :stop_track_time, :stop_track_reason, :is_retracked, :carrier_change_count, :tag, :order_no, :order_time, :email, :lang, :remark, :latest_event_time, :latest_event_info, :days_after_order, :days_after_last_update, :days_of_transit, :days_of_transit_done, :delievery_time, :pickup_time, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          param: (value.key?(:param) ? value[:param] : value["param"]),
          param_type: (value.key?(:param_type) ? value[:param_type] : value["param_type"]),
          origin_country: (value.key?(:origin_country) ? value[:origin_country] : value["origin_country"]),
          ship_date: (value.key?(:ship_date) ? value[:ship_date] : value["ship_date"]),
          destination_postal_code: (value.key?(:destination_postal_code) ? value[:destination_postal_code] : value["destination_postal_code"]),
          destination_country: (value.key?(:destination_country) ? value[:destination_country] : value["destination_country"]),
          destination_city: (value.key?(:destination_city) ? value[:destination_city] : value["destination_city"]),
          shipper: (value.key?(:shipper) ? value[:shipper] : value["shipper"]),
          consignee: (value.key?(:consignee) ? value[:consignee] : value["consignee"]),
          phone_number_last_4: (value.key?(:phone_number_last_4) ? value[:phone_number_last_4] : value["phone_number_last_4"]),
          phone_number: (value.key?(:phone_number) ? value[:phone_number] : value["phone_number"]),
          cpf_or_cnpj: (value.key?(:cpf_or_cnpj) ? value[:cpf_or_cnpj] : value["cpf_or_cnpj"]),
          special_tracking_info: SpecialTrackingInfo.decode((value.key?(:special_tracking_info) ? value[:special_tracking_info] : value["special_tracking_info"])),
          data_origin: (value.key?(:data_origin) ? value[:data_origin] : value["data_origin"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"]),
          final_carrier: (value.key?(:final_carrier) ? value[:final_carrier] : value["final_carrier"]),
          package_status: (value.key?(:package_status) ? value[:package_status] : value["package_status"]),
          shipping_country: (value.key?(:shipping_country) ? value[:shipping_country] : value["shipping_country"]),
          recipient_country: (value.key?(:recipient_country) ? value[:recipient_country] : value["recipient_country"]),
          register_time: (value.key?(:register_time) ? value[:register_time] : value["register_time"]),
          tracking_status: (value.key?(:tracking_status) ? value[:tracking_status] : value["tracking_status"]),
          sync_status: (value.key?(:sync_status) ? value[:sync_status] : value["sync_status"]),
          track_time: (value.key?(:track_time) ? value[:track_time] : value["track_time"]),
          push_time: (value.key?(:push_time) ? value[:push_time] : value["push_time"]),
          push_status: (value.key?(:push_status) ? value[:push_status] : value["push_status"]),
          push_status_code: (value.key?(:push_status_code) ? value[:push_status_code] : value["push_status_code"]),
          stop_track_time: (value.key?(:stop_track_time) ? value[:stop_track_time] : value["stop_track_time"]),
          stop_track_reason: (value.key?(:stop_track_reason) ? value[:stop_track_reason] : value["stop_track_reason"]),
          is_retracked: (value.key?(:is_retracked) ? value[:is_retracked] : value["is_retracked"]),
          carrier_change_count: (value.key?(:carrier_change_count) ? value[:carrier_change_count] : value["carrier_change_count"]),
          tag: (value.key?(:tag) ? value[:tag] : value["tag"]),
          order_no: (value.key?(:order_no) ? value[:order_no] : value["order_no"]),
          order_time: (value.key?(:order_time) ? value[:order_time] : value["order_time"]),
          email: (value.key?(:email) ? value[:email] : value["email"]),
          lang: (value.key?(:lang) ? value[:lang] : value["lang"]),
          remark: (value.key?(:remark) ? value[:remark] : value["remark"]),
          latest_event_time: (value.key?(:latest_event_time) ? value[:latest_event_time] : value["latest_event_time"]),
          latest_event_info: (value.key?(:latest_event_info) ? value[:latest_event_info] : value["latest_event_info"]),
          days_after_order: (value.key?(:days_after_order) ? value[:days_after_order] : value["days_after_order"]),
          days_after_last_update: (value.key?(:days_after_last_update) ? value[:days_after_last_update] : value["days_after_last_update"]),
          days_of_transit: (value.key?(:days_of_transit) ? value[:days_of_transit] : value["days_of_transit"]),
          days_of_transit_done: (value.key?(:days_of_transit_done) ? value[:days_of_transit_done] : value["days_of_transit_done"]),
          delievery_time: (value.key?(:delievery_time) ? value[:delievery_time] : value["delievery_time"]),
          pickup_time: (value.key?(:pickup_time) ? value[:pickup_time] : value["pickup_time"])
        )
      end
    end

    # Type of legacy additional tracking parameter.
    module TrackListItemParamType
      NONE = "None"
      POSTAL_CODE = "PostalCode"
      PHONE_LAST4_DIGITS = "PhoneLast4Digits"
      COUNTRY_POSTAL_CODE = "CountryPostalCode"
      ORIGIN_OFFICE = "OriginOffice"
      CLIENT = "Client"
    end

    # Reason automatic tracking stopped (Expired, ByRequest, or InvalidCarrier).
    module TrackListItemStopTrackReason
      EXPIRED = "Expired"
      BY_REQUEST = "ByRequest"
      INVALID_CARRIER = "InvalidCarrier"
    end

    BatchOperationResponse = Struct.new(:code, :data, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          code: (value.key?(:code) ? value[:code] : value["code"]),
          data: BatchOperationResponseData.decode((value.key?(:data) ? value[:data] : value["data"]))
        )
      end
    end

    BatchOperationResponseData = Struct.new(:accepted, :rejected, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          accepted: (v = (value.key?(:accepted) ? value[:accepted] : value["accepted"]); v.is_a?(Array) ? v.map { |item| TrackNumberRef.decode(item) } : v),
          rejected: (v = (value.key?(:rejected) ? value[:rejected] : value["rejected"]); v.is_a?(Array) ? v.map { |item| RejectedItem.decode(item) } : v)
        )
      end
    end

    ChangeCarrierItem = Struct.new(:number, :carrier_old, :carrier_new, :final_carrier_old, :final_carrier_new, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier_old: (value.key?(:carrier_old) ? value[:carrier_old] : value["carrier_old"]),
          carrier_new: (value.key?(:carrier_new) ? value[:carrier_new] : value["carrier_new"]),
          final_carrier_old: (value.key?(:final_carrier_old) ? value[:final_carrier_old] : value["final_carrier_old"]),
          final_carrier_new: (value.key?(:final_carrier_new) ? value[:final_carrier_new] : value["final_carrier_new"])
        )
      end
    end

    ChangeCarrierResponse = Struct.new(:code, :data, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          code: (value.key?(:code) ? value[:code] : value["code"]),
          data: ChangeCarrierResponseData.decode((value.key?(:data) ? value[:data] : value["data"]))
        )
      end
    end

    ChangeCarrierResponseData = Struct.new(:accepted, :rejected, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          accepted: (v = (value.key?(:accepted) ? value[:accepted] : value["accepted"]); v.is_a?(Array) ? v.map { |item| ChangeCarrierAcceptedItem.decode(item) } : v),
          rejected: (v = (value.key?(:rejected) ? value[:rejected] : value["rejected"]); v.is_a?(Array) ? v.map { |item| RejectedItem.decode(item) } : v)
        )
      end
    end

    ChangeCarrierAcceptedItem = Struct.new(:number, :carrier, :final_carrier, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"]),
          final_carrier: (value.key?(:final_carrier) ? value[:final_carrier] : value["final_carrier"])
        )
      end
    end

    ChangeInfoItem = Struct.new(:number, :carrier, :items, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"]),
          items: ChangeInfoFields.decode((value.key?(:items) ? value[:items] : value["items"]))
        )
      end
    end

    # Set of supplementary fields to update on a registered shipment.
    ChangeInfoFields = Struct.new(:tag, :origin_country, :ship_date, :destination_postal_code, :destination_country, :destination_city, :shipper, :consignee, :phone_number_last_4, :phone_number, :cpf_or_cnpj, :special_tracking_info, :lang, :translation_mode, :remark, :order_no, :order_time, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          tag: (value.key?(:tag) ? value[:tag] : value["tag"]),
          origin_country: (value.key?(:origin_country) ? value[:origin_country] : value["origin_country"]),
          ship_date: (value.key?(:ship_date) ? value[:ship_date] : value["ship_date"]),
          destination_postal_code: (value.key?(:destination_postal_code) ? value[:destination_postal_code] : value["destination_postal_code"]),
          destination_country: (value.key?(:destination_country) ? value[:destination_country] : value["destination_country"]),
          destination_city: (value.key?(:destination_city) ? value[:destination_city] : value["destination_city"]),
          shipper: (value.key?(:shipper) ? value[:shipper] : value["shipper"]),
          consignee: (value.key?(:consignee) ? value[:consignee] : value["consignee"]),
          phone_number_last_4: (value.key?(:phone_number_last_4) ? value[:phone_number_last_4] : value["phone_number_last_4"]),
          phone_number: (value.key?(:phone_number) ? value[:phone_number] : value["phone_number"]),
          cpf_or_cnpj: (value.key?(:cpf_or_cnpj) ? value[:cpf_or_cnpj] : value["cpf_or_cnpj"]),
          special_tracking_info: SpecialTrackingInfo.decode((value.key?(:special_tracking_info) ? value[:special_tracking_info] : value["special_tracking_info"])),
          lang: (value.key?(:lang) ? value[:lang] : value["lang"]),
          translation_mode: (value.key?(:translation_mode) ? value[:translation_mode] : value["translation_mode"]),
          remark: (value.key?(:remark) ? value[:remark] : value["remark"]),
          order_no: (value.key?(:order_no) ? value[:order_no] : value["order_no"]),
          order_time: (value.key?(:order_time) ? value[:order_time] : value["order_time"])
        )
      end
    end

    QuotaResponse = Struct.new(:code, :data, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          code: (value.key?(:code) ? value[:code] : value["code"]),
          data: QuotaResponseData.decode((value.key?(:data) ? value[:data] : value["data"]))
        )
      end
    end

    QuotaResponseData = Struct.new(:quota_total, :quota_used, :quota_remain, :today_used, :max_track_daily, :free_email_quota, :free_email_quotaused, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          quota_total: (value.key?(:quota_total) ? value[:quota_total] : value["quota_total"]),
          quota_used: (value.key?(:quota_used) ? value[:quota_used] : value["quota_used"]),
          quota_remain: (value.key?(:quota_remain) ? value[:quota_remain] : value["quota_remain"]),
          today_used: (value.key?(:today_used) ? value[:today_used] : value["today_used"]),
          max_track_daily: (value.key?(:max_track_daily) ? value[:max_track_daily] : value["max_track_daily"]),
          free_email_quota: (value.key?(:free_email_quota) ? value[:free_email_quota] : value["free_email_quota"]),
          free_email_quotaused: (value.key?(:free_email_quotaused) ? value[:free_email_quotaused] : value["free_email_quotaused"])
        )
      end
    end

    AwbRegisterItem = Struct.new(:number, :tag, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          tag: (value.key?(:tag) ? value[:tag] : value["tag"])
        )
      end
    end

    AwbBatchResponse = Struct.new(:code, :data, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          code: (value.key?(:code) ? value[:code] : value["code"]),
          data: AwbBatchResponseData.decode((value.key?(:data) ? value[:data] : value["data"]))
        )
      end
    end

    AwbBatchResponseData = Struct.new(:accepted, :rejected, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          accepted: (v = (value.key?(:accepted) ? value[:accepted] : value["accepted"]); v.is_a?(Array) ? v.map { |item| AwbAcceptedItem.decode(item) } : v),
          rejected: (v = (value.key?(:rejected) ? value[:rejected] : value["rejected"]); v.is_a?(Array) ? v.map { |item| AwbRejectedItem.decode(item) } : v)
        )
      end
    end

    AwbAcceptedItem = Struct.new(:number, :tag, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          tag: (value.key?(:tag) ? value[:tag] : value["tag"])
        )
      end
    end

    AwbRejectedItem = Struct.new(:number, :error, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          error: AwbErrorDetail.decode((value.key?(:error) ? value[:error] : value["error"]))
        )
      end
    end

    AwbErrorDetail = Struct.new(:code, :message, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          code: (value.key?(:code) ? value[:code] : value["code"]),
          message: (value.key?(:message) ? value[:message] : value["message"])
        )
      end
    end

    AwbTrackListQuery = Struct.new(:number, :icao, :register_time_from, :register_time_to, :track_time_from, :track_time_to, :tracking_status, :push_time_from, :push_time_to, :push_status, :stop_track_time_from, :stop_track_time_to, :package_status, :order_by, :page_no, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          icao: (value.key?(:icao) ? value[:icao] : value["icao"]),
          register_time_from: (value.key?(:register_time_from) ? value[:register_time_from] : value["register_time_from"]),
          register_time_to: (value.key?(:register_time_to) ? value[:register_time_to] : value["register_time_to"]),
          track_time_from: (value.key?(:track_time_from) ? value[:track_time_from] : value["track_time_from"]),
          track_time_to: (value.key?(:track_time_to) ? value[:track_time_to] : value["track_time_to"]),
          tracking_status: (value.key?(:tracking_status) ? value[:tracking_status] : value["tracking_status"]),
          push_time_from: (value.key?(:push_time_from) ? value[:push_time_from] : value["push_time_from"]),
          push_time_to: (value.key?(:push_time_to) ? value[:push_time_to] : value["push_time_to"]),
          push_status: (value.key?(:push_status) ? value[:push_status] : value["push_status"]),
          stop_track_time_from: (value.key?(:stop_track_time_from) ? value[:stop_track_time_from] : value["stop_track_time_from"]),
          stop_track_time_to: (value.key?(:stop_track_time_to) ? value[:stop_track_time_to] : value["stop_track_time_to"]),
          package_status: (value.key?(:package_status) ? value[:package_status] : value["package_status"]),
          order_by: (value.key?(:order_by) ? value[:order_by] : value["order_by"]),
          page_no: (value.key?(:page_no) ? value[:page_no] : value["page_no"])
        )
      end
    end

    # Air Waybill main status (7 enum values).
    module AwbTrackListQueryPackageStatus
      NOT_FOUND = "NotFound"
      BOOKED = "Booked"
      RECEIVED = "Received"
      IN_TRANSIT = "InTransit"
      ARRIVED = "Arrived"
      NOTIFIED = "Notified"
      DELIVERED = "Delivered"
    end

    AwbTrackListResponse = Struct.new(:page, :code, :data, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          page: AwbTrackListResponsePage.decode((value.key?(:page) ? value[:page] : value["page"])),
          code: (value.key?(:code) ? value[:code] : value["code"]),
          data: AwbTrackListResponseData.decode((value.key?(:data) ? value[:data] : value["data"]))
        )
      end
    end

    AwbTrackListResponsePage = Struct.new(:data_total, :page_total, :page_no, :page_size, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          data_total: (value.key?(:data_total) ? value[:data_total] : value["data_total"]),
          page_total: (value.key?(:page_total) ? value[:page_total] : value["page_total"]),
          page_no: (value.key?(:page_no) ? value[:page_no] : value["page_no"]),
          page_size: (value.key?(:page_size) ? value[:page_size] : value["page_size"])
        )
      end
    end

    AwbTrackListResponseData = Struct.new(:accepted, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          accepted: (v = (value.key?(:accepted) ? value[:accepted] : value["accepted"]); v.is_a?(Array) ? v.map { |item| AwbTrackListItem.decode(item) } : v)
        )
      end
    end

    AwbTrackListItem = Struct.new(:number, :icao, :origin, :origin_iata, :destination, :destination_iata, :pieces, :weight, :volume, :is_house_awb, :register_time, :tracking_status, :package_status, :track_time, :push_time, :push_status, :push_status_code, :stop_track_time, :stop_track_reason, :is_retracked, :tag, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          icao: (value.key?(:icao) ? value[:icao] : value["icao"]),
          origin: (value.key?(:origin) ? value[:origin] : value["origin"]),
          origin_iata: (value.key?(:origin_iata) ? value[:origin_iata] : value["origin_iata"]),
          destination: (value.key?(:destination) ? value[:destination] : value["destination"]),
          destination_iata: (value.key?(:destination_iata) ? value[:destination_iata] : value["destination_iata"]),
          pieces: (value.key?(:pieces) ? value[:pieces] : value["pieces"]),
          weight: (value.key?(:weight) ? value[:weight] : value["weight"]),
          volume: (value.key?(:volume) ? value[:volume] : value["volume"]),
          is_house_awb: (value.key?(:is_house_awb) ? value[:is_house_awb] : value["is_house_awb"]),
          register_time: (value.key?(:register_time) ? value[:register_time] : value["register_time"]),
          tracking_status: (value.key?(:tracking_status) ? value[:tracking_status] : value["tracking_status"]),
          package_status: (value.key?(:package_status) ? value[:package_status] : value["package_status"]),
          track_time: (value.key?(:track_time) ? value[:track_time] : value["track_time"]),
          push_time: (value.key?(:push_time) ? value[:push_time] : value["push_time"]),
          push_status: (value.key?(:push_status) ? value[:push_status] : value["push_status"]),
          push_status_code: (value.key?(:push_status_code) ? value[:push_status_code] : value["push_status_code"]),
          stop_track_time: (value.key?(:stop_track_time) ? value[:stop_track_time] : value["stop_track_time"]),
          stop_track_reason: (value.key?(:stop_track_reason) ? value[:stop_track_reason] : value["stop_track_reason"]),
          is_retracked: (value.key?(:is_retracked) ? value[:is_retracked] : value["is_retracked"]),
          tag: (value.key?(:tag) ? value[:tag] : value["tag"])
        )
      end
    end

    AwbNumberRef = Struct.new(:number, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"])
        )
      end
    end

    AwbTrackInfoResponse = Struct.new(:code, :data, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          code: (value.key?(:code) ? value[:code] : value["code"]),
          data: AwbTrackInfoResponseData.decode((value.key?(:data) ? value[:data] : value["data"]))
        )
      end
    end

    AwbTrackInfoResponseData = Struct.new(:accepted, :rejected, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          accepted: (v = (value.key?(:accepted) ? value[:accepted] : value["accepted"]); v.is_a?(Array) ? v.map { |item| AwbTrackInfoDetail.decode(item) } : v),
          rejected: (v = (value.key?(:rejected) ? value[:rejected] : value["rejected"]); v.is_a?(Array) ? v.map { |item| AwbRejectedItem.decode(item) } : v)
        )
      end
    end

    AwbTrackInfoDetail = Struct.new(:number, :carrier, :icao, :tag, :track_info, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"]),
          icao: (value.key?(:icao) ? value[:icao] : value["icao"]),
          tag: (value.key?(:tag) ? value[:tag] : value["tag"]),
          track_info: AwbTrackInfoDetailTrackInfo.decode((value.key?(:track_info) ? value[:track_info] : value["track_info"]))
        )
      end
    end

    AwbTrackInfoDetailTrackInfo = Struct.new(:active, :shipment, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          active: AwbTrackInfoDetailTrackInfoActive.decode((value.key?(:active) ? value[:active] : value["active"])),
          shipment: AwbTrackInfoDetailTrackInfoShipment.decode((value.key?(:shipment) ? value[:shipment] : value["shipment"]))
        )
      end
    end

    # Active flight summary and airport routing.
    AwbTrackInfoDetailTrackInfoActive = Struct.new(:latest_flight, :is_house_awb, :flight_routes, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          latest_flight: AwbTrackInfoDetailTrackInfoActiveLatestFlight.decode((value.key?(:latest_flight) ? value[:latest_flight] : value["latest_flight"])),
          is_house_awb: (value.key?(:is_house_awb) ? value[:is_house_awb] : value["is_house_awb"]),
          flight_routes: AwbTrackInfoDetailTrackInfoActiveFlightRoutes.decode((value.key?(:flight_routes) ? value[:flight_routes] : value["flight_routes"]))
        )
      end
    end

    # Current or most recent flight leg.
    AwbTrackInfoDetailTrackInfoActiveLatestFlight = Struct.new(:flight_no, :departure, :arrived, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          flight_no: (value.key?(:flight_no) ? value[:flight_no] : value["flight_no"]),
          departure: AwbFlightTimestamp.decode((value.key?(:departure) ? value[:departure] : value["departure"])),
          arrived: AwbFlightTimestamp.decode((value.key?(:arrived) ? value[:arrived] : value["arrived"]))
        )
      end
    end

    AwbFlightTimestamp = Struct.new(:date_type, :date, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          date_type: (value.key?(:date_type) ? value[:date_type] : value["date_type"]),
          date: (value.key?(:date) ? value[:date] : value["date"])
        )
      end
    end

    # Key time type: STD, STA, ETD, ETA, ATD, ATA, UTD, or UTA.
    module AwbFlightTimestampDateType
      STD = "STD"
      STA = "STA"
      ETD = "ETD"
      ETA = "ETA"
      ATD = "ATD"
      ATA = "ATA"
      UTD = "UTD"
      UTA = "UTA"
    end

    AwbTrackInfoDetailTrackInfoActiveFlightRoutes = Struct.new(:airport_routes, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          airport_routes: (value.key?(:airport_routes) ? value[:airport_routes] : value["airport_routes"])
        )
      end
    end

    # Full shipment synchronization status, basic AWB info, flight segments, and tracking events.
    AwbTrackInfoDetailTrackInfoShipment = Struct.new(:latest_hash, :latest_sync_status, :latest_sync_time, :latest_status, :awb_info, :awb_transport_infos, :awb_tracking_infos, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          latest_hash: (value.key?(:latest_hash) ? value[:latest_hash] : value["latest_hash"]),
          latest_sync_status: (value.key?(:latest_sync_status) ? value[:latest_sync_status] : value["latest_sync_status"]),
          latest_sync_time: (value.key?(:latest_sync_time) ? value[:latest_sync_time] : value["latest_sync_time"]),
          latest_status: AwbTrackInfoDetailTrackInfoShipmentLatestStatus.decode((value.key?(:latest_status) ? value[:latest_status] : value["latest_status"])),
          awb_info: AwbBasicInfo.decode((value.key?(:awb_info) ? value[:awb_info] : value["awb_info"])),
          awb_transport_infos: (v = (value.key?(:awb_transport_infos) ? value[:awb_transport_infos] : value["awb_transport_infos"]); v.is_a?(Array) ? v.map { |item| AwbTransportLeg.decode(item) } : v),
          awb_tracking_infos: (v = (value.key?(:awb_tracking_infos) ? value[:awb_tracking_infos] : value["awb_tracking_infos"]); v.is_a?(Array) ? v.map { |item| AwbTrackingEvent.decode(item) } : v)
        )
      end
    end

    AwbTrackInfoDetailTrackInfoShipmentLatestStatus = Struct.new(:status, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          status: (value.key?(:status) ? value[:status] : value["status"])
        )
      end
    end

    # Basic Air Waybill metadata.
    AwbBasicInfo = Struct.new(:name, :pieces, :weight, :weight_unit, :volume, :volume_unit, :origin_iata, :origin, :destination_iata, :destination, :shipper, :shipper_phone, :consignee, :consignee_phone, :status, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          name: (value.key?(:name) ? value[:name] : value["name"]),
          pieces: (value.key?(:pieces) ? value[:pieces] : value["pieces"]),
          weight: (value.key?(:weight) ? value[:weight] : value["weight"]),
          weight_unit: (value.key?(:weight_unit) ? value[:weight_unit] : value["weight_unit"]),
          volume: (value.key?(:volume) ? value[:volume] : value["volume"]),
          volume_unit: (value.key?(:volume_unit) ? value[:volume_unit] : value["volume_unit"]),
          origin_iata: (value.key?(:origin_iata) ? value[:origin_iata] : value["origin_iata"]),
          origin: (value.key?(:origin) ? value[:origin] : value["origin"]),
          destination_iata: (value.key?(:destination_iata) ? value[:destination_iata] : value["destination_iata"]),
          destination: (value.key?(:destination) ? value[:destination] : value["destination"]),
          shipper: (value.key?(:shipper) ? value[:shipper] : value["shipper"]),
          shipper_phone: (value.key?(:shipper_phone) ? value[:shipper_phone] : value["shipper_phone"]),
          consignee: (value.key?(:consignee) ? value[:consignee] : value["consignee"]),
          consignee_phone: (value.key?(:consignee_phone) ? value[:consignee_phone] : value["consignee_phone"]),
          status: (value.key?(:status) ? value[:status] : value["status"])
        )
      end
    end

    # Flight segment schedule and actual timestamps.
    AwbTransportLeg = Struct.new(:flight_no, :std, :sta, :etd, :eta, :atd, :ata, :utd, :uta, :origin_iata, :origin, :destination_iata, :destination, :pieces, :weight, :weight_unit, :volume, :volume_unit, :status, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          flight_no: (value.key?(:flight_no) ? value[:flight_no] : value["flight_no"]),
          std: (value.key?(:std) ? value[:std] : value["std"]),
          sta: (value.key?(:sta) ? value[:sta] : value["sta"]),
          etd: (value.key?(:etd) ? value[:etd] : value["etd"]),
          eta: (value.key?(:eta) ? value[:eta] : value["eta"]),
          atd: (value.key?(:atd) ? value[:atd] : value["atd"]),
          ata: (value.key?(:ata) ? value[:ata] : value["ata"]),
          utd: (value.key?(:utd) ? value[:utd] : value["utd"]),
          uta: (value.key?(:uta) ? value[:uta] : value["uta"]),
          origin_iata: (value.key?(:origin_iata) ? value[:origin_iata] : value["origin_iata"]),
          origin: (value.key?(:origin) ? value[:origin] : value["origin"]),
          destination_iata: (value.key?(:destination_iata) ? value[:destination_iata] : value["destination_iata"]),
          destination: (value.key?(:destination) ? value[:destination] : value["destination"]),
          pieces: (value.key?(:pieces) ? value[:pieces] : value["pieces"]),
          weight: (value.key?(:weight) ? value[:weight] : value["weight"]),
          weight_unit: (value.key?(:weight_unit) ? value[:weight_unit] : value["weight_unit"]),
          volume: (value.key?(:volume) ? value[:volume] : value["volume"]),
          volume_unit: (value.key?(:volume_unit) ? value[:volume_unit] : value["volume_unit"]),
          status: (value.key?(:status) ? value[:status] : value["status"])
        )
      end
    end

    # Airline cargo milestone or IATA Cargo-IMP status event.
    AwbTrackingEvent = Struct.new(:flight_no, :status_code, :description, :date, :planned, :station, :pieces, :weight, :weight_unit, :volume, :volume_unit, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          flight_no: (value.key?(:flight_no) ? value[:flight_no] : value["flight_no"]),
          status_code: (value.key?(:status_code) ? value[:status_code] : value["status_code"]),
          description: (value.key?(:description) ? value[:description] : value["description"]),
          date: (value.key?(:date) ? value[:date] : value["date"]),
          planned: (value.key?(:planned) ? value[:planned] : value["planned"]),
          station: (value.key?(:station) ? value[:station] : value["station"]),
          pieces: (value.key?(:pieces) ? value[:pieces] : value["pieces"]),
          weight: (value.key?(:weight) ? value[:weight] : value["weight"]),
          weight_unit: (value.key?(:weight_unit) ? value[:weight_unit] : value["weight_unit"]),
          volume: (value.key?(:volume) ? value[:volume] : value["volume"]),
          volume_unit: (value.key?(:volume_unit) ? value[:volume_unit] : value["volume_unit"])
        )
      end
    end
  end
end

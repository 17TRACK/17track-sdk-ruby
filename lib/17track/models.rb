module API17Track
  module Models
    RegisterItemV1 = Struct.new(:number, :extra_param, :carrier, :final_carrier, :auto_detection, :tag, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          extra_param: (value.key?(:extra_param) ? value[:extra_param] : value["extra_param"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"]),
          final_carrier: (value.key?(:final_carrier) ? value[:final_carrier] : value["final_carrier"]),
          auto_detection: (value.key?(:auto_detection) ? value[:auto_detection] : value["auto_detection"]),
          tag: (value.key?(:tag) ? value[:tag] : value["tag"])
        )
      end
    end

    RegisterResponseV1 = Struct.new(:code, :data, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          code: (value.key?(:code) ? value[:code] : value["code"]),
          data: RegisterResponseV1Data.decode((value.key?(:data) ? value[:data] : value["data"]))
        )
      end
    end

    RegisterResponseV1Data = Struct.new(:accepted, :rejected, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          accepted: (v = (value.key?(:accepted) ? value[:accepted] : value["accepted"]); v.is_a?(Array) ? v.map { |item| RegisterResponseV1DataAcceptedItem.decode(item) } : v),
          rejected: (v = (value.key?(:rejected) ? value[:rejected] : value["rejected"]); v.is_a?(Array) ? v.map { |item| RegisterResponseV1DataRejectedItem.decode(item) } : v)
        )
      end
    end

    RegisterResponseV1DataAcceptedItem = Struct.new(:origin, :number, :carrier, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          origin: (value.key?(:origin) ? value[:origin] : value["origin"]),
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"])
        )
      end
    end

    RegisterResponseV1DataRejectedItem = Struct.new(:number, :carrier, :error, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"]),
          error: ErrorDetailV1.decode((value.key?(:error) ? value[:error] : value["error"]))
        )
      end
    end

    ErrorDetailV1 = Struct.new(:code, :message, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          code: (value.key?(:code) ? value[:code] : value["code"]),
          message: (value.key?(:message) ? value[:message] : value["message"])
        )
      end
    end

    TrackNumberRefV1 = Struct.new(:number, :carrier, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"])
        )
      end
    end

    TrackInfoResponseV1 = Struct.new(:code, :data, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          code: (value.key?(:code) ? value[:code] : value["code"]),
          data: TrackInfoResponseV1Data.decode((value.key?(:data) ? value[:data] : value["data"]))
        )
      end
    end

    TrackInfoResponseV1Data = Struct.new(:accepted, :rejected, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          accepted: (v = (value.key?(:accepted) ? value[:accepted] : value["accepted"]); v.is_a?(Array) ? v.map { |item| TrackInfoResponseV1DataAcceptedItem.decode(item) } : v),
          rejected: (v = (value.key?(:rejected) ? value[:rejected] : value["rejected"]); v.is_a?(Array) ? v.map { |item| RegisterResponseV1DataRejectedItem.decode(item) } : v)
        )
      end
    end

    TrackInfoResponseV1DataAcceptedItem = Struct.new(:number, :tag, :track, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          tag: (value.key?(:tag) ? value[:tag] : value["tag"]),
          track: TrackInfoResponseV1DataAcceptedItemTrack.decode((value.key?(:track) ? value[:track] : value["track"]))
        )
      end
    end

    # Legacy v1 compact tracking structure.
    TrackInfoResponseV1DataAcceptedItemTrack = Struct.new(:w1, :w2, :b, :c, :z0, :z1, :z2, :z9, :ygt1, :ygt2, :ygt9, :ylt1, :ylt2, :ylt9, :is1, :is2, :ln1, :ln2, :ln9, :hs, :e, :f, :yt, :zex, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          w1: (value.key?(:w1) ? value[:w1] : value["w1"]),
          w2: (value.key?(:w2) ? value[:w2] : value["w2"]),
          b: (value.key?(:b) ? value[:b] : value["b"]),
          c: (value.key?(:c) ? value[:c] : value["c"]),
          z0: EventV1.decode((value.key?(:z0) ? value[:z0] : value["z0"])),
          z1: (v = (value.key?(:z1) ? value[:z1] : value["z1"]); v.is_a?(Array) ? v.map { |item| EventV1.decode(item) } : v),
          z2: (v = (value.key?(:z2) ? value[:z2] : value["z2"]); v.is_a?(Array) ? v.map { |item| EventV1.decode(item) } : v),
          z9: (v = (value.key?(:z9) ? value[:z9] : value["z9"]); v.is_a?(Array) ? v.map { |item| EventV1.decode(item) } : v),
          ygt1: (value.key?(:ygt1) ? value[:ygt1] : value["ygt1"]),
          ygt2: (value.key?(:ygt2) ? value[:ygt2] : value["ygt2"]),
          ygt9: (value.key?(:ygt9) ? value[:ygt9] : value["ygt9"]),
          ylt1: (value.key?(:ylt1) ? value[:ylt1] : value["ylt1"]),
          ylt2: (value.key?(:ylt2) ? value[:ylt2] : value["ylt2"]),
          ylt9: (value.key?(:ylt9) ? value[:ylt9] : value["ylt9"]),
          is1: (value.key?(:is1) ? value[:is1] : value["is1"]),
          is2: (value.key?(:is2) ? value[:is2] : value["is2"]),
          ln1: (value.key?(:ln1) ? value[:ln1] : value["ln1"]),
          ln2: (value.key?(:ln2) ? value[:ln2] : value["ln2"]),
          ln9: (value.key?(:ln9) ? value[:ln9] : value["ln9"]),
          hs: (value.key?(:hs) ? value[:hs] : value["hs"]),
          e: (value.key?(:e) ? value[:e] : value["e"]),
          f: (value.key?(:f) ? value[:f] : value["f"]),
          yt: (value.key?(:yt) ? value[:yt] : value["yt"]),
          zex: TrackInfoResponseV1DataAcceptedItemTrackZex.decode((value.key?(:zex) ? value[:zex] : value["zex"]))
        )
      end
    end

    # Legacy v1 compact tracking event object.
    EventV1 = Struct.new(:a, :b, :c, :d, :z, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          a: (value.key?(:a) ? value[:a] : value["a"]),
          b: (value.key?(:b) ? value[:b] : value["b"]),
          c: (value.key?(:c) ? value[:c] : value["c"]),
          d: (value.key?(:d) ? value[:d] : value["d"]),
          z: (value.key?(:z) ? value[:z] : value["z"])
        )
      end
    end

    # Legacy integer package status (0=NotFound, 10=InTransit, 20=Expired, 30=PickUp, 35=Undelivered, 40=Delivered, 50=Alert).
    module TrackInfoResponseV1DataAcceptedItemTrackE
      NUMBER_0 = 0
      NUMBER_10 = 10
      NUMBER_20 = 20
      NUMBER_30 = 30
      NUMBER_35 = 35
      NUMBER_40 = 40
      NUMBER_50 = 50
    end

    # Tracking information extension.
    TrackInfoResponseV1DataAcceptedItemTrackZex = Struct.new(:tr_c, :tr_n, keyword_init: true) do
      def self.wire_names
        { tr_c: "trC", tr_n: "trN" }
      end

      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          tr_c: (value.key?(:tr_c) ? value[:tr_c] : (value.key?("trC".to_sym) ? value["trC".to_sym] : value["trC"])),
          tr_n: (value.key?(:tr_n) ? value[:tr_n] : (value.key?("trN".to_sym) ? value["trN".to_sym] : value["trN"]))
        )
      end
    end

    TrackListQueryV1 = Struct.new(:number, :carrier, :register_time_from, :register_time_to, :tracking_time_from, :tracking_time_to, :push_time_from, :push_time_to, :push_state, :stop_time_from, :stop_time_to, :package_state, :tracking_state, :page_no, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"]),
          register_time_from: (value.key?(:register_time_from) ? value[:register_time_from] : value["register_time_from"]),
          register_time_to: (value.key?(:register_time_to) ? value[:register_time_to] : value["register_time_to"]),
          tracking_time_from: (value.key?(:tracking_time_from) ? value[:tracking_time_from] : value["tracking_time_from"]),
          tracking_time_to: (value.key?(:tracking_time_to) ? value[:tracking_time_to] : value["tracking_time_to"]),
          push_time_from: (value.key?(:push_time_from) ? value[:push_time_from] : value["push_time_from"]),
          push_time_to: (value.key?(:push_time_to) ? value[:push_time_to] : value["push_time_to"]),
          push_state: (value.key?(:push_state) ? value[:push_state] : value["push_state"]),
          stop_time_from: (value.key?(:stop_time_from) ? value[:stop_time_from] : value["stop_time_from"]),
          stop_time_to: (value.key?(:stop_time_to) ? value[:stop_time_to] : value["stop_time_to"]),
          package_state: (value.key?(:package_state) ? value[:package_state] : value["package_state"]),
          tracking_state: (value.key?(:tracking_state) ? value[:tracking_state] : value["tracking_state"]),
          page_no: (value.key?(:page_no) ? value[:page_no] : value["page_no"])
        )
      end
    end

    # Push status: 0 = Not pushed, 1 = Success, 2 = Failure.
    module TrackListQueryV1PushState
      NUMBER_0 = 0
      NUMBER_1 = 1
      NUMBER_2 = 2
    end

    # Tracking status: 1 = Automatic tracking, 0 = Tracking stopped.
    module TrackListQueryV1TrackingState
      NUMBER_0 = 0
      NUMBER_1 = 1
    end

    TrackListResponseV1 = Struct.new(:code, :data, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          code: (value.key?(:code) ? value[:code] : value["code"]),
          data: TrackListResponseV1Data.decode((value.key?(:data) ? value[:data] : value["data"]))
        )
      end
    end

    TrackListResponseV1Data = Struct.new(:accepted, :errors, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          accepted: (v = (value.key?(:accepted) ? value[:accepted] : value["accepted"]); v.is_a?(Array) ? v.map { |item| TrackListResponseV1DataAcceptedItem.decode(item) } : v),
          errors: (v = (value.key?(:errors) ? value[:errors] : value["errors"]); v.is_a?(Array) ? v.map { |item| ErrorDetailV1.decode(item) } : v)
        )
      end
    end

    TrackListResponseV1DataAcceptedItem = Struct.new(:number, :w1, :w2, :b, :c, :e, :rt, :tt, :pt, :ps, :st, :sr, :ir, :ts, :mc, :tag, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          w1: (value.key?(:w1) ? value[:w1] : value["w1"]),
          w2: (value.key?(:w2) ? value[:w2] : value["w2"]),
          b: (value.key?(:b) ? value[:b] : value["b"]),
          c: (value.key?(:c) ? value[:c] : value["c"]),
          e: (value.key?(:e) ? value[:e] : value["e"]),
          rt: (value.key?(:rt) ? value[:rt] : value["rt"]),
          tt: (value.key?(:tt) ? value[:tt] : value["tt"]),
          pt: (value.key?(:pt) ? value[:pt] : value["pt"]),
          ps: (value.key?(:ps) ? value[:ps] : value["ps"]),
          st: (value.key?(:st) ? value[:st] : value["st"]),
          sr: (value.key?(:sr) ? value[:sr] : value["sr"]),
          ir: (value.key?(:ir) ? value[:ir] : value["ir"]),
          ts: (value.key?(:ts) ? value[:ts] : value["ts"]),
          mc: (value.key?(:mc) ? value[:mc] : value["mc"]),
          tag: (value.key?(:tag) ? value[:tag] : value["tag"])
        )
      end
    end

    BatchResponseV1 = Struct.new(:code, :data, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          code: (value.key?(:code) ? value[:code] : value["code"]),
          data: BatchResponseV1Data.decode((value.key?(:data) ? value[:data] : value["data"]))
        )
      end
    end

    BatchResponseV1Data = Struct.new(:accepted, :rejected, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          accepted: (v = (value.key?(:accepted) ? value[:accepted] : value["accepted"]); v.is_a?(Array) ? v.map { |item| TrackNumberRefV1.decode(item) } : v),
          rejected: (v = (value.key?(:rejected) ? value[:rejected] : value["rejected"]); v.is_a?(Array) ? v.map { |item| RegisterResponseV1DataRejectedItem.decode(item) } : v)
        )
      end
    end

    ChangeCarrierItemV1 = Struct.new(:number, :carrier_old, :carrier_new, :final_carrier_old, :final_carrier_new, keyword_init: true) do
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

    ChangeInfoItemV1 = Struct.new(:number, :carrier, :items, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"]),
          items: ChangeInfoItemV1Items.decode((value.key?(:items) ? value[:items] : value["items"]))
        )
      end
    end

    # Data items to update (tag and param).
    ChangeInfoItemV1Items = Struct.new(:tag, :param, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          tag: (value.key?(:tag) ? value[:tag] : value["tag"]),
          param: (value.key?(:param) ? value[:param] : value["param"])
        )
      end
    end

    DeleteTrackItemV1 = Struct.new(:number, :carrier, keyword_init: true) do
      def self.decode(value)
        return nil if value.nil?
        return value unless value.is_a?(Hash)
        new(
          number: (value.key?(:number) ? value[:number] : value["number"]),
          carrier: (value.key?(:carrier) ? value[:carrier] : value["carrier"])
        )
      end
    end
  end
end

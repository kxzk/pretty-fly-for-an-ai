module Tello
  class Client
    DISTANCE_RANGE = 20..500

    def connect
      "command"
    end

    def takeoff
      "takeoff"
    end

    def land
      "land"
    end

    def up(distance)
      validate_distance!(distance)
      "up #{distance}"
    end

    def down(distance)
      validate_distance!(distance)
      "down #{distance}"
    end

    def left(distance)
      validate_distance!(distance)
      "left #{distance}"
    end

    def right(distance)
      validate_distance!(distance)
      "right #{distance}"
    end

    def forward(distance)
      validate_distance!(distance)
      "forward #{distance}"
    end

    def back(distance)
      validate_distance!(distance)
      "back #{distance}"
    end

    private

    def validate_distance!(value)
      return if DISTANCE_RANGE.include?(value)
      raise ArgumentError, "[error] value must be between #{DISTANCE_RANGE.min} and #{DISTANCE_RANGE.max}"
    end
  end
end

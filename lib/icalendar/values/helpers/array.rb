# frozen_string_literal: true

module Icalendar
  module Values
    module Helpers

      class Array < Value

        attr_reader :value_delimiter

        def initialize(value, klass, params = {}, context = {})
          context = Icalendar::DowncasedHash(context)
          @value_delimiter = context['delimiter'] || ','
          mapped = if value.is_a? ::Array
                    value.map do |v|
                      if v.is_a? Icalendar::Values::Helpers::Array
                        Icalendar::Values::Helpers::Array.new v.value, klass, v.ical_params, context.merge(delimiter: v.value_delimiter)
                      elsif v.is_a? ::Array
                        Icalendar::Values::Helpers::Array.new v, klass, params, context.merge(delimiter: value_delimiter)
                      elsif v.is_a? Icalendar::Value
                        v
                      else
                        # A trailing Z adds a UTC marker only to this value.
                        item_params = klass.is_a?(Module) && klass <= TimeWithZone ? params.merge({}) : params
                        klass.new v, item_params, context
                      end
                    end
                  else
                    [klass.new(value, params, context)]
                  end
          super mapped
        end

        def params_ical
          value.each do |v|
            v.ical_params.each do |key, param|
              # UTC values already carry a trailing Z (RFC 5545, section 3.2.19).
              next if key == 'tzid' && v.is_a?(TimeWithZone) && v.tz_utc

              ical_params[key] = param
            end
          end
          super
        end

        def value_ical
          value.map do |v|
            v.value_ical
          end.join value_delimiter
        end

        def valid?
          klass = value.first.class
          !value.all? { |v| v.class == klass }
        end

        def value_type
          value.first.value_type
        end

        private

        def needs_value_type?(default_type)
          value.first.class != default_type
        end
      end

    end
  end
end

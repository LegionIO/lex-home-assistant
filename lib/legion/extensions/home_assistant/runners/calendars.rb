# frozen_string_literal: true

require 'legion/extensions/home_assistant/helpers/client'

module Legion
  module Extensions
    module HomeAssistant
      module Runners
        module Calendars
          include Legion::Extensions::HomeAssistant::Helpers::Client

          def list_calendars(**)
            response = connection(**).get('/api/calendars')
            { result: response.body }
          end

          def get_calendar_events(entity_id:, start_time:, end_time:, **)
            params = { start: start_time, end: end_time }
            response = connection(**).get("/api/calendars/#{entity_id}", params)
            { result: response.body }
          end

          include Legion::Extensions::Helpers::Lex if Legion::Extensions.const_defined?(:Helpers) &&
                                                      Legion::Extensions::Helpers.const_defined?(:Lex)
        end
      end
    end
  end
end

# frozen_string_literal: true

require 'legion/extensions/home_assistant/helpers/client'

module Legion
  module Extensions
    module HomeAssistant
      module Runners
        module Events
          include Legion::Extensions::HomeAssistant::Helpers::Client

          def list_events(**)
            response = connection(**).get('/api/events')
            { result: response.body }
          end

          def fire_event(event_type:, event_data: {}, **)
            response = connection(**).post("/api/events/#{event_type}", event_data)
            { result: response.body }
          end

          include Legion::Extensions::Helpers::Lex if Legion::Extensions.const_defined?(:Helpers) &&
                                                      Legion::Extensions::Helpers.const_defined?(:Lex)
        end
      end
    end
  end
end

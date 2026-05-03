# frozen_string_literal: true

require 'legion/extensions/home_assistant/helpers/client'

module Legion
  module Extensions
    module HomeAssistant
      module Runners
        module Logbook
          include Legion::Extensions::HomeAssistant::Helpers::Client

          def get_logbook(timestamp: nil, entity: nil, end_time: nil, **)
            path = timestamp ? "/api/logbook/#{timestamp}" : '/api/logbook'
            params = {}
            params[:entity] = entity if entity
            params[:end_time] = end_time if end_time
            response = connection(**).get(path, params)
            { result: response.body }
          end

          include Legion::Extensions::Helpers::Lex if Legion::Extensions.const_defined?(:Helpers) &&
                                                      Legion::Extensions::Helpers.const_defined?(:Lex)
        end
      end
    end
  end
end

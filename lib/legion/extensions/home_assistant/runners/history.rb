# frozen_string_literal: true

require 'legion/extensions/home_assistant/helpers/client'

module Legion
  module Extensions
    module HomeAssistant
      module Runners
        module History
          include Legion::Extensions::HomeAssistant::Helpers::Client

          def get_history(filter_entity_id:, timestamp: nil, end_time: nil, minimal_response: false,
                          no_attributes: false, significant_changes_only: false, **)
            path = timestamp ? "/api/history/period/#{timestamp}" : '/api/history/period'
            params = { filter_entity_id: filter_entity_id }
            params[:end_time] = end_time if end_time
            params[:minimal_response] = '' if minimal_response
            params[:no_attributes] = '' if no_attributes
            params[:significant_changes_only] = '' if significant_changes_only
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

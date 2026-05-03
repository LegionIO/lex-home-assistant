# frozen_string_literal: true

require 'legion/extensions/home_assistant/helpers/client'

module Legion
  module Extensions
    module HomeAssistant
      module Runners
        module Entities
          include Legion::Extensions::HomeAssistant::Helpers::Client

          def list_entities(**)
            response = connection(**).get('/api/states')
            { result: response.body }
          end

          def get_entity(entity_id:, **)
            response = connection(**).get("/api/states/#{entity_id}")
            { result: response.body }
          end

          include Legion::Extensions::Helpers::Lex if Legion::Extensions.const_defined?(:Helpers) &&
                                                      Legion::Extensions::Helpers.const_defined?(:Lex)
        end
      end
    end
  end
end

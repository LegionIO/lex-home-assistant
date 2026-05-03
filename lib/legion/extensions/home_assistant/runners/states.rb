# frozen_string_literal: true

require 'legion/extensions/home_assistant/helpers/client'

module Legion
  module Extensions
    module HomeAssistant
      module Runners
        module States
          include Legion::Extensions::HomeAssistant::Helpers::Client

          def list_states(**)
            response = connection(**).get('/api/states')
            { result: response.body }
          end

          def get_state(entity_id:, **)
            response = connection(**).get("/api/states/#{entity_id}")
            { result: response.body }
          end

          def set_state(entity_id:, state:, attributes: {}, **)
            payload = { state: state, attributes: attributes }
            response = connection(**).post("/api/states/#{entity_id}", payload)
            { result: response.body }
          end

          def delete_state(entity_id:, **)
            response = connection(**).delete("/api/states/#{entity_id}")
            { result: response.status == 200 }
          end

          include Legion::Extensions::Helpers::Lex if Legion::Extensions.const_defined?(:Helpers) &&
                                                      Legion::Extensions::Helpers.const_defined?(:Lex)
        end
      end
    end
  end
end

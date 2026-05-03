# frozen_string_literal: true

require 'legion/extensions/home_assistant/helpers/client'

module Legion
  module Extensions
    module HomeAssistant
      module Runners
        module Intents
          include Legion::Extensions::HomeAssistant::Helpers::Client

          def handle_intent(name:, data: {}, **)
            response = connection(**).post('/api/intent/handle', { name: name, data: data })
            { result: response.body }
          end

          include Legion::Extensions::Helpers::Lex if Legion::Extensions.const_defined?(:Helpers) &&
                                                      Legion::Extensions::Helpers.const_defined?(:Lex)
        end
      end
    end
  end
end

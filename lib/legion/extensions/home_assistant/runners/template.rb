# frozen_string_literal: true

require 'legion/extensions/home_assistant/helpers/client'

module Legion
  module Extensions
    module HomeAssistant
      module Runners
        module Template
          include Legion::Extensions::HomeAssistant::Helpers::Client

          def render_template(template:, **)
            response = connection(**).post('/api/template', { template: template })
            { result: response.body }
          end

          include Legion::Extensions::Helpers::Lex if Legion::Extensions.const_defined?(:Helpers) &&
                                                      Legion::Extensions::Helpers.const_defined?(:Lex)
        end
      end
    end
  end
end

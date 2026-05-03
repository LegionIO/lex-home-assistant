# frozen_string_literal: true

require 'legion/extensions/home_assistant/helpers/client'

module Legion
  module Extensions
    module HomeAssistant
      module Runners
        module Config
          include Legion::Extensions::HomeAssistant::Helpers::Client

          def api_status(**)
            response = connection(**).get('/api/')
            { result: response.body }
          end

          def get_config(**)
            response = connection(**).get('/api/config')
            { result: response.body }
          end

          def get_components(**)
            response = connection(**).get('/api/components')
            { result: response.body }
          end

          def check_config(**)
            response = connection(**).post('/api/config/core/check_config')
            { result: response.body }
          end

          def get_error_log(**)
            conn = connection(**)
            conn.headers.delete('Content-Type')
            response = conn.get('/api/error_log')
            { result: response.body }
          end

          include Legion::Extensions::Helpers::Lex if Legion::Extensions.const_defined?(:Helpers) &&
                                                      Legion::Extensions::Helpers.const_defined?(:Lex)
        end
      end
    end
  end
end

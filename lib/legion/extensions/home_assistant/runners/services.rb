# frozen_string_literal: true

require 'legion/extensions/home_assistant/helpers/client'

module Legion
  module Extensions
    module HomeAssistant
      module Runners
        module Services
          include Legion::Extensions::HomeAssistant::Helpers::Client

          def list_services(**)
            response = connection(**).get('/api/services')
            { result: response.body }
          end

          def call_service(domain:, service:, service_data: {}, return_response: false, **)
            path = "/api/services/#{domain}/#{service}"
            path += '?return_response' if return_response
            response = connection(**).post(path, service_data)
            { result: response.body }
          end

          include Legion::Extensions::Helpers::Lex if Legion::Extensions.const_defined?(:Helpers) &&
                                                      Legion::Extensions::Helpers.const_defined?(:Lex)
        end
      end
    end
  end
end

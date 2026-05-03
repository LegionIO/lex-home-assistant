# frozen_string_literal: true

require 'faraday'

module Legion
  module Extensions
    module HomeAssistant
      module Helpers
        module Client
          def connection(api_url: 'http://homeassistant.local:8123', token: nil, **_opts)
            Faraday.new(url: api_url) do |conn|
              conn.request :json
              conn.response :json, content_type: /\bjson$/
              conn.headers['Content-Type'] = 'application/json'
              conn.headers['Authorization'] = "Bearer #{token}" if token
            end
          end
        end
      end
    end
  end
end

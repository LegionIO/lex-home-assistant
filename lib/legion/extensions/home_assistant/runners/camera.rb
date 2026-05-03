# frozen_string_literal: true

require 'legion/extensions/home_assistant/helpers/client'

module Legion
  module Extensions
    module HomeAssistant
      module Runners
        module Camera
          include Legion::Extensions::HomeAssistant::Helpers::Client

          def get_camera_image(entity_id:, time: nil, **)
            params = {}
            params[:time] = time if time
            conn = connection(**)
            conn.headers.delete('Content-Type')
            response = conn.get("/api/camera_proxy/#{entity_id}", params)
            { result: response.body, content_type: response.headers['content-type'] }
          end

          include Legion::Extensions::Helpers::Lex if Legion::Extensions.const_defined?(:Helpers) &&
                                                      Legion::Extensions::Helpers.const_defined?(:Lex)
        end
      end
    end
  end
end

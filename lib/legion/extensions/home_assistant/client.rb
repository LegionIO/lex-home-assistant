# frozen_string_literal: true

require 'legion/extensions/home_assistant/helpers/client'
require 'legion/extensions/home_assistant/runners/config'
require 'legion/extensions/home_assistant/runners/entities'
require 'legion/extensions/home_assistant/runners/states'
require 'legion/extensions/home_assistant/runners/services'
require 'legion/extensions/home_assistant/runners/events'
require 'legion/extensions/home_assistant/runners/history'
require 'legion/extensions/home_assistant/runners/logbook'
require 'legion/extensions/home_assistant/runners/calendars'
require 'legion/extensions/home_assistant/runners/template'
require 'legion/extensions/home_assistant/runners/intents'
require 'legion/extensions/home_assistant/runners/camera'

module Legion
  module Extensions
    module HomeAssistant
      class Client
        include Helpers::Client
        include Runners::Config
        include Runners::Entities
        include Runners::States
        include Runners::Services
        include Runners::Events
        include Runners::History
        include Runners::Logbook
        include Runners::Calendars
        include Runners::Template
        include Runners::Intents
        include Runners::Camera

        attr_reader :opts

        def initialize(token: nil, api_url: 'http://homeassistant.local:8123', **extra)
          @opts = { token: token, api_url: api_url, **extra }
        end

        def connection(**override)
          super(**@opts.merge(override))
        end
      end
    end
  end
end

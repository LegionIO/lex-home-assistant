# lex-home_assistant: Home Assistant Integration for LegionIO

**Repository Level 3 Documentation**
- **Parent**: `/Users/miverso2/rubymine/legion/extensions-other/CLAUDE.md`
- **Grandparent**: `/Users/miverso2/rubymine/legion/CLAUDE.md`

## Purpose

Legion Extension that connects LegionIO to Home Assistant via the REST API. Provides runners for config, entities, states, services, events, history, logbook, calendars, templates, intents, and camera proxy.

**GitHub**: https://github.com/LegionIO/lex-home_assistant
**License**: MIT
**Version**: 0.2.0

## Architecture

```
Legion::Extensions::HomeAssistant
├── Runners/
│   ├── Config       # api_status, get_config, get_components, check_config, get_error_log
│   ├── Entities     # list_entities, get_entity
│   ├── States       # list_states, get_state, set_state, delete_state
│   ├── Services     # list_services, call_service (with return_response support)
│   ├── Events       # list_events, fire_event
│   ├── History      # get_history (timestamp, entity filter, minimal/significant flags)
│   ├── Logbook      # get_logbook (entity filter, time range)
│   ├── Calendars    # list_calendars, get_calendar_events
│   ├── Template     # render_template
│   ├── Intents      # handle_intent
│   └── Camera       # get_camera_image
├── Helpers/
│   └── Client       # Faraday connection (Home Assistant REST API, Bearer token auth)
└── Client           # Standalone client class (includes all runners)
```

## Key Files

| Path | Purpose |
|------|---------|
| `lib/legion/extensions/home_assistant.rb` | Entry point, extension registration |
| `lib/legion/extensions/home_assistant/client.rb` | Standalone Client class |
| `lib/legion/extensions/home_assistant/helpers/client.rb` | Faraday connection builder (Bearer token auth) |
| `lib/legion/extensions/home_assistant/runners/` | All runners |

## Authentication

Home Assistant uses long-lived access tokens. Generate one from the Home Assistant profile page under Long-Lived Access Tokens. Pass it as `token:` at client construction.

```ruby
client = Legion::Extensions::HomeAssistant::Client.new(
  token:   'your-long-lived-access-token',
  api_url: 'http://homeassistant.local:8123'
)
```

## Dependencies

| Gem | Purpose |
|-----|---------|
| `faraday` (>= 2.0) | HTTP client for Home Assistant REST API |

## Development

```bash
bundle install
bundle exec rspec
bundle exec rubocop
```

---

**Maintained By**: Matthew Iverson (@Esity)

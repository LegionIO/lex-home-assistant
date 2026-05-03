# Changelog

## [0.2.0] - 2026-05-03

### Changed
- **BREAKING**: Renamed gem from `lex-home-assistant` to `lex-home_assistant` (matches `Legion::Extensions::HomeAssistant` module)
- **BREAKING**: Client `url:` parameter renamed to `api_url:` for consistency with other LEX gems
- **BREAKING**: Return keys normalized to `{ result: }` across all runners (was `{ entities: }`, `{ state: }`, `{ services: }`)
- Client `api_url:` default changed from `http://homeassistant.local:8123/api` to `http://homeassistant.local:8123` (paths now include `/api` prefix)
- Removed `settings` method from Client (unused)
- Updated Gemfile to match standard LEX pattern (dropped webmock, rubocop-rspec, pinned rake)

### Added
- `Runners::Config` — api_status, get_config, get_components, check_config, get_error_log
- `Runners::Events` — list_events, fire_event
- `Runners::History` — get_history (with timestamp, entity filter, minimal_response, significant_changes_only)
- `Runners::Logbook` — get_logbook (with entity filter, time range)
- `Runners::Calendars` — list_calendars, get_calendar_events
- `Runners::Template` — render_template
- `Runners::Intents` — handle_intent
- `Runners::Camera` — get_camera_image
- `Runners::States#list_states` — list all entity states
- `Runners::States#delete_state` — remove an entity
- `Runners::Services#call_service` now supports `return_response:` parameter
- `Helpers::Lex` conditional include on all runners for framework integration

## [0.1.2] - 2026-03-22

### Changed
- Add legion-cache, legion-crypt, legion-data, legion-json, legion-logging, legion-settings, legion-transport as runtime dependencies
- Update spec_helper with real sub-gem helper stubs for Helpers::Lex

## [0.1.0] - 2026-03-21

### Added
- Initial release
- `Helpers::Client` — Faraday connection builder targeting Home Assistant REST API with Bearer token auth
- `Runners::Entities` — list_entities, get_entity
- `Runners::Services` — list_services, call_service
- `Runners::States` — get_state, set_state
- Standalone `Client` class for use outside the Legion framework

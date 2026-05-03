# frozen_string_literal: true

RSpec.describe Legion::Extensions::HomeAssistant::Client do
  subject(:client) { described_class.new(token: 'test-token') }

  it 'stores opts with defaults' do
    expect(client.opts[:token]).to eq('test-token')
    expect(client.opts[:api_url]).to eq('http://homeassistant.local:8123')
  end

  it 'allows custom api_url' do
    custom = described_class.new(token: 'tok', api_url: 'http://192.168.1.100:8123')
    expect(custom.opts[:api_url]).to eq('http://192.168.1.100:8123')
  end

  it 'includes all runner modules' do
    expect(client).to respond_to(:api_status)
    expect(client).to respond_to(:get_config)
    expect(client).to respond_to(:get_components)
    expect(client).to respond_to(:check_config)
    expect(client).to respond_to(:get_error_log)
    expect(client).to respond_to(:list_entities)
    expect(client).to respond_to(:get_entity)
    expect(client).to respond_to(:list_states)
    expect(client).to respond_to(:get_state)
    expect(client).to respond_to(:set_state)
    expect(client).to respond_to(:delete_state)
    expect(client).to respond_to(:list_services)
    expect(client).to respond_to(:call_service)
    expect(client).to respond_to(:list_events)
    expect(client).to respond_to(:fire_event)
    expect(client).to respond_to(:get_history)
    expect(client).to respond_to(:get_logbook)
    expect(client).to respond_to(:list_calendars)
    expect(client).to respond_to(:get_calendar_events)
    expect(client).to respond_to(:render_template)
    expect(client).to respond_to(:handle_intent)
    expect(client).to respond_to(:get_camera_image)
  end

  describe '#connection' do
    it 'returns a Faraday connection' do
      expect(client.connection).to be_a(Faraday::Connection)
    end
  end
end

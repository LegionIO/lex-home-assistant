# frozen_string_literal: true

RSpec.describe Legion::Extensions::HomeAssistant::Runners::Events do
  let(:client) { Legion::Extensions::HomeAssistant::Client.new(token: 'test-token') }
  let(:conn) { instance_double(Faraday::Connection) }

  before { allow(client).to receive(:connection).and_return(conn) }

  describe '#list_events' do
    it 'fetches event types' do
      body = [{ 'event' => 'state_changed', 'listener_count' => 5 }]
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:get).with('/api/events').and_return(response)
      result = client.list_events
      expect(result[:result].first['event']).to eq('state_changed')
    end
  end

  describe '#fire_event' do
    it 'fires a custom event' do
      response = instance_double(Faraday::Response, body: { 'message' => 'Event my_event fired.' })
      allow(conn).to receive(:post).with('/api/events/my_event', { key: 'value' }).and_return(response)
      result = client.fire_event(event_type: 'my_event', event_data: { key: 'value' })
      expect(result[:result]['message']).to include('my_event')
    end

    it 'fires with empty data' do
      response = instance_double(Faraday::Response, body: { 'message' => 'Event test fired.' })
      allow(conn).to receive(:post).with('/api/events/test', {}).and_return(response)
      result = client.fire_event(event_type: 'test')
      expect(result[:result]['message']).to include('test')
    end
  end
end

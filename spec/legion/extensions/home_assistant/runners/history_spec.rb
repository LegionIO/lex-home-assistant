# frozen_string_literal: true

RSpec.describe Legion::Extensions::HomeAssistant::Runners::History do
  let(:client) { Legion::Extensions::HomeAssistant::Client.new(token: 'test-token') }
  let(:conn) { instance_double(Faraday::Connection) }

  before { allow(client).to receive(:connection).and_return(conn) }

  describe '#get_history' do
    it 'fetches history for an entity' do
      body = [[{ 'entity_id' => 'sensor.temp', 'state' => '70' }]]
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:get).with('/api/history/period', hash_including(filter_entity_id: 'sensor.temp')).and_return(response)
      result = client.get_history(filter_entity_id: 'sensor.temp')
      expect(result[:result].first.first['entity_id']).to eq('sensor.temp')
    end

    it 'includes timestamp in path' do
      body = [[]]
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:get).with('/api/history/period/2026-05-01T00:00:00+00:00',
                                        hash_including(filter_entity_id: 'light.kitchen')).and_return(response)
      result = client.get_history(filter_entity_id: 'light.kitchen', timestamp: '2026-05-01T00:00:00+00:00')
      expect(result[:result]).to eq([[]])
    end

    it 'passes optional filters' do
      body = [[]]
      response = instance_double(Faraday::Response, body: body)
      expected = { filter_entity_id: 'sensor.temp', end_time: '2026-05-02T00:00:00', minimal_response: '',
                   significant_changes_only: '' }
      allow(conn).to receive(:get).with('/api/history/period', hash_including(expected)).and_return(response)
      result = client.get_history(filter_entity_id: 'sensor.temp', end_time: '2026-05-02T00:00:00',
                                  minimal_response: true, significant_changes_only: true)
      expect(result[:result]).to eq([[]])
    end
  end
end

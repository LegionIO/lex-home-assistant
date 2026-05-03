# frozen_string_literal: true

RSpec.describe Legion::Extensions::HomeAssistant::Runners::Logbook do
  let(:client) { Legion::Extensions::HomeAssistant::Client.new(token: 'test-token') }
  let(:conn) { instance_double(Faraday::Connection) }

  before { allow(client).to receive(:connection).and_return(conn) }

  describe '#get_logbook' do
    it 'fetches logbook entries' do
      body = [{ 'domain' => 'light', 'entity_id' => 'light.kitchen', 'message' => 'turned on' }]
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:get).with('/api/logbook', {}).and_return(response)
      result = client.get_logbook
      expect(result[:result].first['domain']).to eq('light')
    end

    it 'filters by entity and time range' do
      body = []
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:get).with('/api/logbook/2026-05-01T00:00:00',
                                        hash_including(entity:   'light.kitchen',
                                                       end_time: '2026-05-02T00:00:00')).and_return(response)
      result = client.get_logbook(timestamp: '2026-05-01T00:00:00', entity: 'light.kitchen',
                                  end_time: '2026-05-02T00:00:00')
      expect(result[:result]).to eq([])
    end
  end
end

# frozen_string_literal: true

RSpec.describe Legion::Extensions::HomeAssistant::Runners::Services do
  let(:client) { Legion::Extensions::HomeAssistant::Client.new(token: 'test-token') }
  let(:conn) { instance_double(Faraday::Connection) }

  before { allow(client).to receive(:connection).and_return(conn) }

  describe '#list_services' do
    it 'fetches available services' do
      body = [{ 'domain' => 'light', 'services' => { 'turn_on' => {}, 'turn_off' => {} } }]
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:get).with('/api/services').and_return(response)
      result = client.list_services
      expect(result[:result].first['domain']).to eq('light')
    end
  end

  describe '#call_service' do
    it 'calls a service' do
      body = [{ 'entity_id' => 'light.kitchen', 'state' => 'on' }]
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:post).with('/api/services/light/turn_on', { entity_id: 'light.kitchen' }).and_return(response)
      result = client.call_service(domain: 'light', service: 'turn_on', service_data: { entity_id: 'light.kitchen' })
      expect(result[:result].first['state']).to eq('on')
    end

    it 'supports return_response' do
      body = { 'service_response' => { 'result' => 'ok' } }
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:post).with('/api/services/weather/get_forecast?return_response', {}).and_return(response)
      result = client.call_service(domain: 'weather', service: 'get_forecast', return_response: true)
      expect(result[:result]).to have_key('service_response')
    end
  end
end

# frozen_string_literal: true

RSpec.describe Legion::Extensions::HomeAssistant::Runners::States do
  let(:client) { Legion::Extensions::HomeAssistant::Client.new(token: 'test-token') }
  let(:conn) { instance_double(Faraday::Connection) }

  before { allow(client).to receive(:connection).and_return(conn) }

  describe '#list_states' do
    it 'fetches all states' do
      body = [{ 'entity_id' => 'light.kitchen', 'state' => 'on' }]
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:get).with('/api/states').and_return(response)
      result = client.list_states
      expect(result[:result].first['entity_id']).to eq('light.kitchen')
    end
  end

  describe '#get_state' do
    it 'returns the state of an entity' do
      body = { 'entity_id' => 'sensor.temperature', 'state' => '21.5',
               'attributes' => { 'unit_of_measurement' => '°C' } }
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:get).with('/api/states/sensor.temperature').and_return(response)
      result = client.get_state(entity_id: 'sensor.temperature')
      expect(result[:result]['state']).to eq('21.5')
    end
  end

  describe '#set_state' do
    it 'sets the state of an entity' do
      body = { 'entity_id' => 'sensor.temperature', 'state' => '22.0' }
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:post).with('/api/states/sensor.temperature',
                                         hash_including(state: '22.0')).and_return(response)
      result = client.set_state(entity_id: 'sensor.temperature', state: '22.0')
      expect(result[:result]['state']).to eq('22.0')
    end

    it 'passes attributes' do
      body = { 'entity_id' => 'sensor.custom', 'state' => '100', 'attributes' => { 'unit' => '%' } }
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:post).with('/api/states/sensor.custom',
                                         hash_including(attributes: { unit: '%' })).and_return(response)
      result = client.set_state(entity_id: 'sensor.custom', state: '100', attributes: { unit: '%' })
      expect(result[:result]['attributes']['unit']).to eq('%')
    end
  end

  describe '#delete_state' do
    it 'removes an entity' do
      response = instance_double(Faraday::Response, status: 200)
      allow(conn).to receive(:delete).with('/api/states/sensor.old').and_return(response)
      result = client.delete_state(entity_id: 'sensor.old')
      expect(result[:result]).to be true
    end
  end
end

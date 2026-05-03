# frozen_string_literal: true

RSpec.describe Legion::Extensions::HomeAssistant::Runners::Entities do
  let(:client) { Legion::Extensions::HomeAssistant::Client.new(token: 'test-token') }
  let(:conn) { instance_double(Faraday::Connection) }

  before { allow(client).to receive(:connection).and_return(conn) }

  describe '#list_entities' do
    it 'returns all entities' do
      body = [{ 'entity_id' => 'light.living_room', 'state' => 'on' },
              { 'entity_id' => 'sensor.temperature', 'state' => '21.5' }]
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:get).with('/api/states').and_return(response)
      result = client.list_entities
      expect(result[:result]).to be_a(Array)
      expect(result[:result].first['entity_id']).to eq('light.living_room')
    end

    it 'returns empty list when no entities exist' do
      response = instance_double(Faraday::Response, body: [])
      allow(conn).to receive(:get).with('/api/states').and_return(response)
      result = client.list_entities
      expect(result[:result]).to eq([])
    end
  end

  describe '#get_entity' do
    it 'returns a single entity' do
      body = { 'entity_id' => 'light.living_room', 'state' => 'on', 'attributes' => { 'brightness' => 200 } }
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:get).with('/api/states/light.living_room').and_return(response)
      result = client.get_entity(entity_id: 'light.living_room')
      expect(result[:result]['entity_id']).to eq('light.living_room')
    end
  end
end

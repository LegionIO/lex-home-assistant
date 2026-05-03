# frozen_string_literal: true

RSpec.describe Legion::Extensions::HomeAssistant::Runners::Intents do
  let(:client) { Legion::Extensions::HomeAssistant::Client.new(token: 'test-token') }
  let(:conn) { instance_double(Faraday::Connection) }

  before { allow(client).to receive(:connection).and_return(conn) }

  describe '#handle_intent' do
    it 'processes an intent' do
      body = { 'speech' => { 'plain' => { 'speech' => 'Turned on the light' } } }
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:post).with('/api/intent/handle',
                                         { name: 'HassTurnOn',
                                           data: { name: { value: 'kitchen light' } } }).and_return(response)
      result = client.handle_intent(name: 'HassTurnOn', data: { name: { value: 'kitchen light' } })
      expect(result[:result]['speech']['plain']['speech']).to include('light')
    end
  end
end

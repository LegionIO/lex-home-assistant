# frozen_string_literal: true

RSpec.describe Legion::Extensions::HomeAssistant::Runners::Config do
  let(:client) { Legion::Extensions::HomeAssistant::Client.new(token: 'test-token') }
  let(:conn) { instance_double(Faraday::Connection) }

  before { allow(client).to receive(:connection).and_return(conn) }

  describe '#api_status' do
    it 'checks API health' do
      response = instance_double(Faraday::Response, body: { 'message' => 'API running.' })
      allow(conn).to receive(:get).with('/api/').and_return(response)
      result = client.api_status
      expect(result[:result]['message']).to eq('API running.')
    end
  end

  describe '#get_config' do
    it 'fetches system configuration' do
      body = { 'location_name' => 'Home', 'time_zone' => 'America/Chicago' }
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:get).with('/api/config').and_return(response)
      result = client.get_config
      expect(result[:result]['location_name']).to eq('Home')
    end
  end

  describe '#get_components' do
    it 'lists loaded components' do
      response = instance_double(Faraday::Response, body: %w[sensor light automation])
      allow(conn).to receive(:get).with('/api/components').and_return(response)
      result = client.get_components
      expect(result[:result]).to include('light')
    end
  end

  describe '#check_config' do
    it 'validates configuration' do
      response = instance_double(Faraday::Response, body: { 'result' => 'valid', 'errors' => nil })
      allow(conn).to receive(:post).with('/api/config/core/check_config').and_return(response)
      result = client.check_config
      expect(result[:result]['result']).to eq('valid')
    end
  end

  describe '#get_error_log' do
    it 'fetches error log' do
      headers = {}
      allow(conn).to receive(:headers).and_return(headers)
      response = instance_double(Faraday::Response, body: '2026-05-03 ERROR something broke')
      allow(conn).to receive(:get).with('/api/error_log').and_return(response)
      result = client.get_error_log
      expect(result[:result]).to include('ERROR')
    end
  end
end

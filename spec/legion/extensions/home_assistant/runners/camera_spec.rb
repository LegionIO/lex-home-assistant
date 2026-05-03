# frozen_string_literal: true

RSpec.describe Legion::Extensions::HomeAssistant::Runners::Camera do
  let(:client) { Legion::Extensions::HomeAssistant::Client.new(token: 'test-token') }
  let(:conn) { instance_double(Faraday::Connection) }

  before do
    allow(client).to receive(:connection).and_return(conn)
    allow(conn).to receive(:headers).and_return({})
  end

  describe '#get_camera_image' do
    it 'fetches camera image' do
      headers = { 'content-type' => 'image/jpeg' }
      response = instance_double(Faraday::Response, body: "\xFF\xD8binary-image-data", headers: headers)
      allow(conn).to receive(:get).with('/api/camera_proxy/camera.front_door', {}).and_return(response)
      result = client.get_camera_image(entity_id: 'camera.front_door')
      expect(result[:content_type]).to eq('image/jpeg')
    end

    it 'passes time parameter' do
      headers = { 'content-type' => 'image/jpeg' }
      response = instance_double(Faraday::Response, body: 'data', headers: headers)
      allow(conn).to receive(:get).with('/api/camera_proxy/camera.front_door',
                                        { time: '2026-05-03T12:00:00' }).and_return(response)
      result = client.get_camera_image(entity_id: 'camera.front_door', time: '2026-05-03T12:00:00')
      expect(result[:result]).to eq('data')
    end
  end
end

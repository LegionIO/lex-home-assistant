# frozen_string_literal: true

RSpec.describe Legion::Extensions::HomeAssistant::Runners::Template do
  let(:client) { Legion::Extensions::HomeAssistant::Client.new(token: 'test-token') }
  let(:conn) { instance_double(Faraday::Connection) }

  before { allow(client).to receive(:connection).and_return(conn) }

  describe '#render_template' do
    it 'renders a Jinja2 template' do
      response = instance_double(Faraday::Response, body: 'It is 72.5 degrees')
      allow(conn).to receive(:post).with('/api/template',
                                         { template: '{{ states("sensor.temperature") }}' }).and_return(response)
      result = client.render_template(template: '{{ states("sensor.temperature") }}')
      expect(result[:result]).to eq('It is 72.5 degrees')
    end
  end
end

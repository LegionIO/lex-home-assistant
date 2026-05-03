# frozen_string_literal: true

RSpec.describe Legion::Extensions::HomeAssistant::Runners::Calendars do
  let(:client) { Legion::Extensions::HomeAssistant::Client.new(token: 'test-token') }
  let(:conn) { instance_double(Faraday::Connection) }

  before { allow(client).to receive(:connection).and_return(conn) }

  describe '#list_calendars' do
    it 'fetches calendar entities' do
      body = [{ 'entity_id' => 'calendar.personal', 'name' => 'Personal' }]
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:get).with('/api/calendars').and_return(response)
      result = client.list_calendars
      expect(result[:result].first['name']).to eq('Personal')
    end
  end

  describe '#get_calendar_events' do
    it 'fetches events in a time range' do
      body = [{ 'summary' => 'Meeting', 'start' => { 'dateTime' => '2026-05-03T10:00:00' } }]
      response = instance_double(Faraday::Response, body: body)
      allow(conn).to receive(:get).with('/api/calendars/calendar.personal',
                                        { start: '2026-05-03T00:00:00',
                                          end:   '2026-05-04T00:00:00' }).and_return(response)
      result = client.get_calendar_events(entity_id:  'calendar.personal',
                                          start_time: '2026-05-03T00:00:00',
                                          end_time:   '2026-05-04T00:00:00')
      expect(result[:result].first['summary']).to eq('Meeting')
    end
  end
end

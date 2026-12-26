require 'spec_helper'

describe Icalendar::Event, 'recurrence date lists' do
  [
    'EXDATE:20270111T090000Z,20270118T090000Z',
    'EXDATE:20270111T090000Z,20270118T090000',
    'EXDATE:20270111T090000,20270118T090000Z'
  ].each do |line|
    it "preserves each UTC marker in #{line}" do
      source = ['BEGIN:VEVENT', 'UID:weekly', 'DTSTAMP:20261201T090000Z',
                'DTSTART:20270104T090000Z', 'RRULE:FREQ=WEEKLY;COUNT=4',
                line, 'END:VEVENT', ''].join("\r\n")

      expect(described_class.parse(source).first.to_ical.split("\r\n")).to include line
    end
  end

  it 'keeps other parameters on UTC recurrence dates' do
    subject.dtstart = '20270104T090000Z'
    dates = %w[20270112T090000Z 20270119T090000Z].map do |date|
      Icalendar::Values::DateTime.new(date, 'x-team' => 'blue')
    end
    subject.append_rdate dates

    expect(subject.to_ical).to include 'RDATE;X-TEAM=blue:20270112T090000Z,20270119T090000Z'
  end

  it 'keeps the TZID of local recurrence dates' do
    subject.dtstart = Icalendar::Values::DateTime.new('20270104T090000', 'tzid' => 'America/Denver')
    dates = %w[20270112T090000 20270119T090000].map do |date|
      Icalendar::Values::DateTime.new(date, 'tzid' => 'America/Denver')
    end
    subject.append_rdate dates

    expect(subject.to_ical).to include 'RDATE;TZID=America/Denver:20270112T090000,20270119T090000'
  end
end

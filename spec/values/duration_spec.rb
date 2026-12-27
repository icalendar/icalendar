require 'spec_helper'

describe Icalendar::Values::Duration do

  subject { described_class.new value }

  describe '#past?' do
    context 'positive explicit' do
      let(:value) { '+P15M' }
      specify { expect(subject.past?).to be false }
    end

    context 'positive implicit' do
      let(:value) { 'P15M' }
      specify { expect(subject.past?).to be false }
    end

    context 'negative' do
      let(:value) { '-P15M' }
      specify { expect(subject.past?).to be true }
    end
  end

  describe '#days' do
    context 'days given' do
      let(:value) { 'P5DT3H' }
      specify { expect(subject.days).to eq 5 }
    end
    context 'no days given' do
      let(:value) { 'P5W' }
      specify { expect(subject.days).to eq 0 }
    end
  end

  describe '#weeks' do
    let(:value) { 'P3W' }
    specify { expect(subject.weeks).to eq 3 }
  end

  describe '#hours' do
    let(:value) { 'PT6H' }
    specify { expect(subject.hours).to eq 6 }
  end

  describe '#minutes' do
    let(:value) { 'P2DT5H45M12S' }
    specify { expect(subject.minutes).to eq 45 }
  end

  describe '#seconds' do
    let(:value) { '-PT5M30S' }
    specify { expect(subject.seconds).to eq 30 }
  end

  describe '#value_ical' do
    let(:value) { 'P2DT4H' }
    specify { expect(subject.value_ical).to eq value }

    {
      'PT1H0M5S' => 'PT1H0M5S',
      '-P2DT3H0M5S' => '-P2DT3H0M5S',
      'PT1H0M0S' => 'PT1H',
      'PT0H0M5S' => 'PT5S',
      'P2DT0H0M5S' => 'P2DT5S',
      '+PT1H2M5S' => 'PT1H2M5S',
      '-P2W' => '-P2W'
    }.each do |input, expected|
      it "serializes #{input} as #{expected}" do
        expect(described_class.new(input).value_ical).to eq expected
      end
    end

    it 'includes zero minutes when seconds are added to whole hours' do
      subject.seconds = 5
      expect(subject.value_ical).to eq 'P2DT4H0M5S'
    end
  end

  describe '#value_ical with a zero-length duration' do
    ['PT0S', 'P0D', 'PT0M', 'PT0H'].each do |input|
      context "parsed from #{input}" do
        let(:value) { input }

        it 'serializes to a valid zero-length duration, not a bare "P"' do
          expect(subject.value_ical).to eq 'PT0S'
        end
      end
    end
  end

  describe '#days=' do
    let(:value) { 'P3D' }
    it 'can set the number of days' do
      subject.days = 4
      expect(subject.value_ical).to eq 'P4D'
    end
  end

  describe 'field access' do
    let(:value) { '-P1DT2H' }

    it 'is backed by a Struct of the duration parts' do
      expect(subject.value).to be_a Icalendar::Values::Duration::Parts
      expect(subject.value.to_h).to eq(past: true, weeks: 0, days: 1, hours: 2, minutes: 0, seconds: 0)
    end

    it 'writes parts through setters' do
      subject.hours = 3
      expect(subject.value_ical).to eq '-P1DT3H'
    end

    it 'copies another duration' do
      expect(described_class.new(subject).value_ical).to eq '-P1DT2H'
    end
  end
end

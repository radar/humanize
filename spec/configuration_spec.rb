# frozen_string_literal: true

require 'spec_helper'

module Humanize
  describe Configuration do
    after(:each) do
      Humanize.reset_config
    end

    describe "#default_locale (deprecated)" do
      it "default value is :en" do
        expect(Humanize.config.default_locale).to eq(:en)
      end

      it "value can be changed using a block" do
        Humanize.configure do |config|
          config.locale = :fr
        end
        expect(Humanize.config.default_locale).to eq(:fr)
        expect(Humanize.config.locale).to eq(:fr)
      end

      it "value can be changed directly" do
        Humanize.config.locale = :fr
        expect(Humanize.config.default_locale).to eq(:fr)
        expect(Humanize.config.locale).to eq(:fr)
      end
    end

    describe "#locale" do
      it "default value is :en" do
        expect(Humanize.config.locale).to eq(:en)
      end

      it "value can be changed using a block" do
        Humanize.configure do |config|
          config.locale = :fr
        end
        expect(Humanize.config.locale).to eq(:fr)
      end

      it "value can be changed directly" do
        Humanize.config.locale = :fr
        expect(Humanize.config.locale).to eq(:fr)
      end
    end
  end
end

RSpec.describe 'English include_and configuration' do
  it 'omits the conjunction within hundreds and between groups when requested' do
    Humanize.configure { |config| config.include_and = false }

    expect(101.humanize).to eq('one hundred one')
    expect(Humanize.format(1_001)).to eq('one thousand one')
    expect(Humanize.format(-101_002)).to eq('negative one hundred one thousand two')
    expect(100_505.humanize).to eq('one hundred thousand, five hundred five')
    expect(0.101.humanize(decimals_as: :number)).to eq('zero point one hundred one')
    expect(101.humanize(locale: :fr)).to eq('cent-un')
  end

  it 'keeps the original English wording by default and after a reset' do
    expect(Humanize.config.include_and).to be(true)
    Humanize.config.include_and = false
    expect(101_001.humanize).to eq('one hundred one thousand one')
    Humanize.reset_config
    expect(101_001.humanize).to eq('one hundred and one thousand and one')
  end
end

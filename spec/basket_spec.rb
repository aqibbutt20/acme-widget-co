# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AcmeWidgetCo::Basket do
  subject(:basket) { described_class.new(catalogue, rules) }

  let(:products) do
    [
      { code: 'R01', name: 'Red Widget', price: 32.95 },
      { code: 'G01', name: 'Green Widget', price: 24.95 },
      { code: 'B01', name: 'Blue Widget', price: 7.95 }
    ]
  end

  let(:catalogue) { AcmeWidgetCo::Catalog.instance(products) }

  let(:rules) do
    [
      AcmeWidgetCo::Rules::OfferRule.new('R01', 2, 0.5),
      AcmeWidgetCo::Rules::DeliveryChargeRule.new(
        50 => 4.95,
        90 => 2.95
      )
    ]
  end

  describe '#total' do
    context 'ignores unknown product codes' do
      it 'calculates as if only known items are added' do
        basket.add('X01')
        basket.add('B01')
        expect(basket.total).to eq(12.9) # 7.95 + 4.95
      end
    end

    context 'two green widgets G01, G01 (below $50 threshold)' do
      it 'applies base delivery charge and no discount' do
        basket.add('G01')
        basket.add('G01')
        expect(basket.total).to eq(54.85) # 49.90 + 4.95
      end
    end

    context 'G01, G01, B01 (between $50 and $90)' do
      it 'applies mid delivery charge and no discount' do
        basket.add('G01')
        basket.add('G01')
        basket.add('B01')
        expect(basket.total).to eq(60.8) # 57.85 + 2.95
      end
    end

    context 'R01, R01, B01, B01 (offer once, mid delivery)' do
      it 'applies a single half-price red and mid delivery' do
        basket.add('R01')
        basket.add('R01')
        basket.add('B01')
        basket.add('B01')
        expect(basket.total).to eq(68.27) # (81.80 - 16.475) + 2.95 -> 68.275 -> 68.27
      end
    end

    context 'R01, R01, R01, R01 (offer twice, free delivery)' do
      it 'applies two half-price reds and free delivery' do
        4.times { basket.add('R01') }
        expect(basket.total).to eq(98.85) # (131.80 - 32.95) + 0
      end
    end

    context 'R01 x5 (offer twice, free delivery)' do
      it 'applies two half-price reds with one full-price remaining' do
        5.times { basket.add('R01') }
        expect(basket.total).to eq(131.8) # (164.75 - 32.95) + 0
      end
    end
  end
end
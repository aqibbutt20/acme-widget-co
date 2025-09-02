# frozen_string_literal: true

module AcmeWidgetCo
  class Basket
    attr_reader :catalogue, :rules, :items

    def initialize(catalogue, rules = [])
      @catalogue = catalogue
      @rules = rules
      @items = []
    end

    def add(product_code)
      product = catalogue.find(product_code)
      items << product if product
    end

    def total
      subtotal = items.sum(&:price)
      discount = calculate_discount
      delivery_charge = calculate_delivery_charge(subtotal - discount)

      ((subtotal - discount + delivery_charge) * 100).to_i / 100.0
    end

    def print_total
      puts "#{items.map(&:name).join(', ')}: $#{total}"
    end

    private

    def calculate_discount
      rules.select { |rule| rule.is_a?(AcmeWidgetCo::Rules::OfferRule) }
           .sum { |rule| rule.apply(items) }
    end

    def calculate_delivery_charge(subtotal)
      delivery_rule = rules.find { |rule| rule.is_a?(AcmeWidgetCo::Rules::DeliveryChargeRule) }
      delivery_rule ? delivery_rule.apply(subtotal) : 0
    end
  end
end



# frozen_string_literal: true

module AcmeWidgetCo
  module Rules
    class OfferRule
      attr_reader :product_code, :quantity, :discount_multiplier

      def initialize(product_code, quantity, discount_multiplier)
        @product_code = product_code
        @quantity = quantity
        @discount_multiplier = discount_multiplier
      end

      def apply(items)
        applicable_items = items.select { |item| item.code == product_code }
        discount = 0

        applicable_items.each_slice(quantity) do |slice|
          discount += slice.last.price * discount_multiplier if slice.length == quantity
        end
        discount
      end
    end
  end
end



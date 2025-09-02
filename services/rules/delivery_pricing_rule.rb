# frozen_string_literal: true

module AcmeWidgetCo
  module Rules
    class DeliveryChargeRule
      attr_reader :thresholds

      def initialize(thresholds)
        @thresholds = thresholds.sort.to_h
      end

      def apply(subtotal)
        thresholds.each do |threshold, cost|
          return cost if subtotal < threshold
        end
        0
      end
    end
  end
end



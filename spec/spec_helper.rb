# frozen_string_literal: true

require_relative '../services/product'
require_relative '../services/product_catalog_service'
require_relative '../services/rules/red_widget_offer_rule'
require_relative '../services/rules/delivery_pricing_rule'
require_relative '../services/checkout_basket_service'

RSpec.configure do |config|
  config.expect_with :rspec do |expectations|
    expectations.include_chain_clauses_in_custom_matcher_descriptions = true
  end

  config.mock_with :rspec do |mocks|
    mocks.verify_partial_doubles = true
  end
end

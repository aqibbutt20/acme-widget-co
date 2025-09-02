# frozen_string_literal: true

require_relative 'services/product'
require_relative 'services/product_catalog_service'
require_relative 'services/rules/red_widget_offer_rule'
require_relative 'services/rules/delivery_pricing_rule'
require_relative 'services/checkout_basket_service'


# Catalouge
catalogue = AcmeWidgetCo::Catalog.instance

# Products
products = [
  AcmeWidgetCo::Product.new(code: 'R01', name: 'Red Widget', price: 32.95),
  AcmeWidgetCo::Product.new(code: 'G01', name: 'Green Widget', price: 24.95),
  AcmeWidgetCo::Product.new(code: 'B01', name: 'Blue Widget', price: 7.95)
]
products.map { |product| catalogue.add(product) }

# Rules
rules = [
  AcmeWidgetCo::Rules::OfferRule.new('R01', 2, 0.5),
  AcmeWidgetCo::Rules::DeliveryChargeRule.new(
    50 => 4.95,
    90 => 2.95
  )
]


# --- Example Baskets ---

puts "=== ACME WIDGET CO - BASKET EXAMPLES ===\n"

# Basket 1: B01, G01 (Under $50 threshold)
basket1 = AcmeWidgetCo::Basket.new(catalogue, rules)
basket1.add('B01')
basket1.add('G01')
basket1.print_total # Expected: $37.85

# Basket 2: R01, R01 (Red widget offer applied)
basket2 = AcmeWidgetCo::Basket.new(catalogue, rules)
basket2.add('R01')
basket2.add('R01')
basket2.print_total # Expected: $54.37

# Basket 3: R01, G01 (Between $50-$90 threshold)
basket3 = AcmeWidgetCo::Basket.new(catalogue, rules)
basket3.add('R01')
basket3.add('G01')
basket3.print_total # Expected: $60.85

# Basket 4: B01, B01, R01, R01, R01 (Complex mix with offer)
basket4 = AcmeWidgetCo::Basket.new(catalogue, rules)
basket4.add('B01')
basket4.add('B01')
basket4.add('R01')
basket4.add('R01')
basket4.add('R01')
basket4.print_total # Expected: $98.27

# Basket 5: Single item (minimum delivery charge)
basket5 = AcmeWidgetCo::Basket.new(catalogue, rules)
basket5.add('B01')
basket5.print_total # Expected: $12.90 (7.95 + 4.95)

# Basket 6: Multiple blue widgets (testing quantity)
basket6 = AcmeWidgetCo::Basket.new(catalogue, rules)
basket6.add('B01')
basket6.add('B01')
basket6.add('B01')
basket6.add('B01')
basket6.print_total # Expected: $36.75 (31.80 + 4.95)

# Basket 7: Green widgets to test $50 threshold
basket7 = AcmeWidgetCo::Basket.new(catalogue, rules)
basket7.add('G01')
basket7.add('G01')
basket7.print_total # Expected: $54.85 (49.90 + 4.95)

# Basket 8: Mixed items to test $90 threshold
basket8 = AcmeWidgetCo::Basket.new(catalogue, rules)
basket8.add('G01')
basket8.add('G01')
basket8.add('G01')
basket8.add('B01')
basket8.print_total # Expected: $82.80 (79.85 + 2.95)

# Basket 9: Large order for free delivery
basket9 = AcmeWidgetCo::Basket.new(catalogue, rules)
basket9.add('R01')
basket9.add('R01')
basket9.add('R01')
basket9.add('G01')
basket9.print_total # Expected: $123.80 (123.80 + 0.00)

# Basket 10: Maximum red widget offer (4 items)
basket10 = AcmeWidgetCo::Basket.new(catalogue, rules)
basket10.add('R01')
basket10.add('R01')
basket10.add('R01')
basket10.add('R01')
basket10.print_total # Expected: $98.85 (131.80 - 32.95 + 0.00)

puts "\n=== END OF EXAMPLES ==="

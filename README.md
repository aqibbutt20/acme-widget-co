Acme Widget Co. Sales System
============================

This repository provides a compact proof of concept for Acme Widget Co’s sales system. It exposes a small basket interface for adding products and computing a checkout total that includes delivery fees and promotional discounts.

Design
------

The system is intentionally small, modular, and easy to extend. Core building blocks:

*   **Basket**: Public API for the checkout flow; stores items and produces totals.
    
*   **Catalog**: Source of truth for products and prices.
    
*   **Rules**: Pluggable pricing behaviors (delivery fees, offers). Add or swap rules without touching the basket.
    

The basket receives its dependencies (catalog and rules) via dependency injection, which keeps the code testable and configurable.

Project Structure
-----------------

```
├── Gemfile
├── Gemfile.lock
├── main.rb
├── lib
│   └── acme_widget_co
│       ├── basket.rb
│       ├── catalog.rb
│       ├── product.rb
│       └── rules
│           ├── delivery_charge_rule.rb
│           └── offer_rule.rb
└── spec
    ├── basket_spec.rb
    └── spec_helper.rb
```

Prerequisites
-------------

You’ll need:

*   **Ruby** 3.2.2 (see `.ruby-version`).
    
*   **Bundler** for dependency management (`gem install bundler`).
    

Getting Started
---------------

1.  Install deps: `bundle install`
    
2.  Run the demo script: `ruby main.rb`
    
3.  Execute tests: `bundle exec rspec`
    

Assumptions
-----------

*   The “buy one red widget, get the second half price” promo applies to pairs of `R01` (each second `R01` is discounted by 50%).
    
*   Delivery is computed from the post-discount subtotal:
    - Subtotal < $50.00 → $4.95
    - $50.00 ≤ Subtotal < $90.00 → $2.95
    - Subtotal ≥ $90.00 → free
    
*   Totals are truncated (not rounded) to two decimal places.
    
*   Unknown product codes are ignored (no item is added if the code is not found in the catalog).
    
*   The product catalog is a per-process singleton via `Catalog.instance`. The first invocation can seed products; subsequent calls reuse the same instance.
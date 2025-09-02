# frozen_string_literal: true

module AcmeWidgetCo
  class Catalog
    attr_reader :products

    def self.instance(products_data = [])
      @instance ||= new(products_data)
    end

    def initialize(products_data = [])
      @products = products_data.each_with_object({}) do |product_hash, memo|
        product = AcmeWidgetCo::Product.new(**product_hash)
        memo[product.code] = product
      end
    end

    def find(product_code) = products[product_code]

    def add(product)
      products[product.code] = product
    end

    private_class_method :new
  end
end



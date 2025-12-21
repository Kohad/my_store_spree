module Spree
  class BulkDiscountConfiguration < Preferences::Configuration
    preference :enabled, :boolean, default: true
    preference :minimum_quantity, :integer, default: 3
    preference :discount_percentage, :integer, default: 10
  end
end

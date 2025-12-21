module Spree
  module OrderDecorator
    def apply_bulk_discount!
      config = Spree::Config.bulk_discount
      return unless config.enabled

      total_discount = line_items.sum do |line_item|
        next 0 unless line_item.quantity >= config.minimum_quantity

        -(line_item.price * line_item.quantity * config.discount_percentage / 100.0)
      end

      adjustment = adjustments.find_by(label: 'Bulk Discount')

      if total_discount.negative?
        if adjustment
          adjustment.update(amount: total_discount)
        else
          adjustments.create!(
            label: 'Bulk Discount',
            amount: total_discount,
            eligible: true,
            source: self # 🔥 CRITICAL
          )
        end
      else
        adjustment&.destroy
      end
    end
  end
end

Spree::Order.prepend Spree::OrderDecorator

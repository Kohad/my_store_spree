module Spree
  module LineItemDecorator
    def self.prepended(base)
      base.after_save_commit :apply_bulk_discount
    end

    def apply_bulk_discount
      config = Spree::Config.bulk_discount
      adjustment = adjustments.find_by(label: bulk_discount_label)

      if !config.enabled
        adjustment&.destroy
        order.update_with_updater! if order
        return
      end

      if quantity >= config.minimum_quantity
        amount = discount_amount(config.discount_percentage)

        if adjustment
          adjustment.update(amount: amount)
        else
          adjustments.create!(
            label: bulk_discount_label,
            amount: amount,
            order: order,
            eligible: true
          )
        end
      else
        adjustment&.destroy
      end

      order.update_with_updater! if order
    end

    private

    def bulk_discount_label
      'Bulk Discount'
    end

    def discount_amount(percentage)
      -(price * quantity * percentage / 100.0).round(2)
    end
  end
end

Spree::LineItem.prepend Spree::LineItemDecorator

module Spree
  module Admin
    class BulkDiscountsController < Spree::Admin::BaseController
      def edit
        @config = Spree::Config.bulk_discount
      end

      def update
        config = Spree::Config.bulk_discount

        config.enabled = params[:enabled] == '1'
        config.minimum_quantity = params[:minimum_quantity]
        config.discount_percentage = params[:discount_percentage]

        flash[:success] = 'Bulk discount settings updated'
        redirect_to edit_admin_bulk_discount_path
      end
    end
  end
end

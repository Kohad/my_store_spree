Rails.application.config.to_prepare do
  Spree::Core::Configuration.class_eval do
    preference :bulk_discount, :object
  end

  Spree::Config.bulk_discount ||= Spree::BulkDiscountConfiguration.new
end

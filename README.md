🛒 Bulk Discount Feature – Rails + Spree
Overview

This project implements a configurable bulk discount feature in a Spree (Rails) storefront.

The goal is to apply a discount per line item when a customer purchases a minimum quantity of the same product, while fully respecting Spree’s architecture and best practices.

The implementation:

Uses decorators and adjustments

Avoids any Spree core modifications

Works correctly in cart and checkout

Is admin configurable

Updates dynamically when quantities change


✅ Functional Requirements Covered
1. Bulk Discount Rule

If a customer buys 3 or more units of the same product, a 10% discount is applied

Discount applies per line item

Example:

Product A: 3 × 100 = 300 → 270

Product B: 2 × 200 → no discount


2. Admin Configuration

Admin can configure the bulk discount from the backend:

Enable / disable bulk discount

Minimum quantity (default: 3)

Discount percentage (default: 10%)

Configuration is stored using Spree::Config preferences.


3. Cart & Checkout Behavior

Discount is applied in cart

Discount is applied in checkout

Totals update dynamically when quantity changes

Discount is removed automatically if quantity drops below the minimum

Order totals are recalculated using Spree’s OrderUpdater


4. Display Requirements

Original price is shown

Discount amount is shown

Final discounted price is shown

Cart and checkout totals reflect the discounted amount


🏗 Technical Implementation
Key Design Decisions
✔ Decorators

    Spree::LineItem decorator detects eligibility

    Spree::Order decorator applies order-level discount

✔ Adjustments

    Line-item logic determines eligibility

    Discount is applied as an order-level adjustment

    This ensures Spree includes the discount in checkout totals

✔ No Core Modifications

    No files inside spree_core or spree_storefront gems were modified

    All customizations are isolated inside the application


📂 Important Files

    app/models/spree/
├── line_item_decorator.rb   # Detects bulk eligibility
├── order_decorator.rb       # Applies order-level bulk discount

config/initializers/
├── spree_bulk_discount.rb   # Bulk discount preferences

app/views/themes/default/spree/orders/
├── _summary.html.erb        # Displays discount in cart summary



⚙️ How the Discount Works (High Level)

1) Line item quantity changes

2) Line item decorator checks eligibility

3) Order decorator calculates total bulk discount

4) Discount is added as an order adjustment

5) order.update_with_updater! recalculates totals

6) Cart & checkout display the correct discounted total

7) This approach mirrors how Spree promotions work internally.


🚀 Setup Instructions
Prerequisites

Ruby 3.2.2

Rails 8.0.4

PostgreSQL

Node / Yarn (for assets)


Setup

bundle install
rails db:create
rails db:migrate
bin/dev


Visit:

Storefront: http://localhost:3000

Admin: http://localhost:3000/admin

BulkDiscount: http://localhost:3000/admin/bulk_discount/edit



🧪 Testing Status

Manual testing completed for:

Cart updates

Quantity changes

Checkout totals

RSpec tests are optional and not included in this version


🧠 Notes for Reviewers

Order totals in Spree do not automatically include custom line-item adjustments

Therefore, the discount is applied as an order-level adjustment

This ensures compatibility with:

Checkout

Promotions

Taxes

Payments

This design follows Spree best practices and avoids brittle UI-level calculations.
class AddOrderIdToPaymentMethods < ActiveRecord::Migration[7.1]
  def change
    add_column :payment_methods, :order_id, :integer
  end
end

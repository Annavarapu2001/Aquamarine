class AddShippingAndPaymentToOrders < ActiveRecord::Migration[7.1]
  def change
    add_column :orders, :shipping_address, :string unless column_exists?(:orders, :shipping_address)
    add_column :orders, :payment_method, :string unless column_exists?(:orders, :payment_method)
  end
end

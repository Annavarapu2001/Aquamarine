class AddOrderIdToShippingAddresses < ActiveRecord::Migration[7.1]
  def change
    add_column :shipping_addresses, :order_id, :integer
  end
end

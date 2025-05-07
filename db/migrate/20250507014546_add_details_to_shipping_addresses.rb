class AddDetailsToShippingAddresses < ActiveRecord::Migration[7.1]
  def change
    add_column :shipping_addresses, :name, :string
    add_column :shipping_addresses, :address, :string
    add_column :shipping_addresses, :state, :string
    add_column :shipping_addresses, :zip, :string
  end
end

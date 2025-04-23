class AddFieldsToOrders < ActiveRecord::Migration[7.1]
  def change
    add_column :orders, :total_amount, :decimal
    add_column :orders, :card_name, :string
    add_column :orders, :card_number, :string
    add_column :orders, :cvv, :string
    add_column :orders, :expiry_date, :string
  end
end

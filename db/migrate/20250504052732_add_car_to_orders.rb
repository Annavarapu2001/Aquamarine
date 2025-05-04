class AddCarToOrders < ActiveRecord::Migration[7.1]
  def change
    add_reference :orders, :car, null: true, foreign_key: true
  end
end

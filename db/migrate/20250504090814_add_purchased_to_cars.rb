class AddPurchasedToCars < ActiveRecord::Migration[7.1]
  def change
    add_column :cars, :purchased, :boolean, default: false
  end
end

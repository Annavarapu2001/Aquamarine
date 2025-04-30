class AddQuantityToCars < ActiveRecord::Migration[7.1]
  def change
    add_column :cars, :quantity, :integer
  end
end

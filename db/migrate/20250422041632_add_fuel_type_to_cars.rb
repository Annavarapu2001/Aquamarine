class AddFuelTypeToCars < ActiveRecord::Migration[7.1]
  def change
    add_column :cars, :fuel_type, :string
  end
end

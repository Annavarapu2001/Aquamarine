class CreateCars < ActiveRecord::Migration[7.1]
  def change
    create_table :cars do |t|
      t.string :make
      t.string :model
      t.integer :year
      t.float :range
      t.float :ceiling
      t.float :payload
      t.float :price
      t.text :images

      t.timestamps
    end
  end
end

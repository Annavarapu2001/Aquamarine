class CreatePurchases < ActiveRecord::Migration[7.1]
  def change
    create_table :purchases do |t|
      t.string :orderID
      t.references :user, null: false, foreign_key: true
      t.references :car, null: false, foreign_key: true
      t.references :shipping_address, null: false, foreign_key: true
      t.references :payment_method, null: false, foreign_key: true
      t.string :status

      t.timestamps
    end
  end
end

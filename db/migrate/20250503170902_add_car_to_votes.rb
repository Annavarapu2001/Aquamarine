class AddCarToVotes < ActiveRecord::Migration[7.1]
  def change
    add_reference :votes, :car, null: false, foreign_key: true
  end
end

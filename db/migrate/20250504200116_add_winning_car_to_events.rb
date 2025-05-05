class AddWinningCarToEvents < ActiveRecord::Migration[7.1]
  def change
    add_reference :events, :winning_car, foreign_key: { to_table: :cars }
  end
end

class AddApprovedAtToEvents < ActiveRecord::Migration[7.1]
  def change
    add_column :events, :approved_at, :datetime
  end
end

class AddRejectionReasonToEvents < ActiveRecord::Migration[7.1]
  def change
    add_column :events, :rejection_reason, :text
  end
end

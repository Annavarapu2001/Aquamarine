class AddVotingClosedToEvents < ActiveRecord::Migration[7.1]
  def change
    add_column :events, :voting_closed, :boolean
  end
end

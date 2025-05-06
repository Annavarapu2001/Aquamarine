class DropEventFeedbacks < ActiveRecord::Migration[7.1]
  def change
    drop_table :event_feedbacks
  end
end

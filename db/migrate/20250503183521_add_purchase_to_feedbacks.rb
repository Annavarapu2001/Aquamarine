class AddPurchaseToFeedbacks < ActiveRecord::Migration[7.1]
  def change
    add_reference :feedbacks, :purchase, null: false, foreign_key: true
  end
end

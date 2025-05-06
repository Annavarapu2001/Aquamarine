class MakePurchaseIdNullableInFeedbacks < ActiveRecord::Migration[7.1]
  def change
    change_column_null :feedbacks, :purchase_id, true
  end
end

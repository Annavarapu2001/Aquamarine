# == Schema Information
#
# Table name: feedbacks
#
#  id          :bigint           not null, primary key
#  comment     :text
#  rating      :integer
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#  event_id    :bigint           not null
#  purchase_id :bigint           not null
#  user_id     :bigint           not null
#
# Indexes
#
#  index_feedbacks_on_event_id     (event_id)
#  index_feedbacks_on_purchase_id  (purchase_id)
#  index_feedbacks_on_user_id      (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (event_id => events.id)
#  fk_rails_...  (purchase_id => purchases.id)
#  fk_rails_...  (user_id => users.id)
#
class Feedback < ApplicationRecord
    belongs_to :user
    belongs_to :event, optional: true
    belongs_to :purchase, optional: true
    validates :comment, presence: true
end

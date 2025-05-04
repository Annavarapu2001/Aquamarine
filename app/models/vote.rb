
 
class Vote < ApplicationRecord
  belongs_to :user
  belongs_to :event
  belongs_to :car
  belongs_to :registration
 
  validates :user_id, uniqueness: { scope: :event_id, message: "has already voted for this event" }
end
 
 
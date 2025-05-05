
 
# == Schema Information
#
# Table name: votes
#
#  id              :bigint           not null, primary key
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  car_id          :bigint           not null
#  event_id        :bigint           not null
#  registration_id :bigint           not null
#  user_id         :bigint           not null
#
# Indexes
#
#  index_votes_on_car_id           (car_id)
#  index_votes_on_event_id         (event_id)
#  index_votes_on_registration_id  (registration_id)
#  index_votes_on_user_id          (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (car_id => cars.id)
#  fk_rails_...  (event_id => events.id)
#  fk_rails_...  (registration_id => registrations.id)
#  fk_rails_...  (user_id => users.id)
#
class Vote < ApplicationRecord
  belongs_to :user
  belongs_to :event
  belongs_to :car

  validate :cannot_vote_own_car
  validates :user_id, uniqueness: { scope: :event_id, message: "has already voted for this event" }
  private

  def cannot_vote_own_car
    if car.user_id == user_id
      errors.add(:base, "You cannot vote for your own car.")
    end
  end
end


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
require "test_helper"

class VoteTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end

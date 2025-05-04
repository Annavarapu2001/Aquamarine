# == Schema Information
#
# Table name: events
#
#  id               :bigint           not null, primary key
#  approved_at      :datetime
#  date             :date
#  description      :text
#  location         :string
#  rejection_reason :text
#  status           :integer
#  title            :string
#  created_at       :datetime         not null
#  updated_at       :datetime         not null
#  user_id          :bigint           not null
#
# Indexes
#
#  index_events_on_user_id  (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_id => users.id)
#
require "test_helper"

class EventTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end

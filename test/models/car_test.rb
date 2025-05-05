# == Schema Information
#
# Table name: cars
#
#  id         :bigint           not null, primary key
#  ceiling    :float
#  fuel_type  :string
#  images     :text
#  make       :string
#  model      :string
#  payload    :float
#  price      :float
#  purchased  :boolean          default(FALSE)
#  quantity   :integer
#  range      :float
#  year       :integer
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  user_id    :bigint
#
# Indexes
#
#  index_cars_on_user_id  (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_id => users.id)
#
require "test_helper"

class CarTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end

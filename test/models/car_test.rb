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
#  quantity   :integer
#  range      :float
#  year       :integer
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
require "test_helper"

class CarTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end

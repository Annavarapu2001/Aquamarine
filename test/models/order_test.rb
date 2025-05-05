# == Schema Information
#
# Table name: orders
#
#  id                  :bigint           not null, primary key
#  card_name           :string
#  card_number         :string
#  cvv                 :string
#  expiry_date         :string
#  order_date          :datetime
#  payment_method      :string
#  shipping_address    :string
#  status              :string
#  total_amount        :decimal(, )
#  total_price         :decimal(, )
#  created_at          :datetime         not null
#  updated_at          :datetime         not null
#  car_id              :bigint
#  shipping_address_id :integer
#  user_id             :bigint           not null
#
# Indexes
#
#  index_orders_on_car_id   (car_id)
#  index_orders_on_user_id  (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (car_id => cars.id)
#  fk_rails_...  (user_id => users.id)
#
require "test_helper"

class OrderTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end

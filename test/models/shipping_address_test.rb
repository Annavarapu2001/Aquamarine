# == Schema Information
#
# Table name: shipping_addresses
#
#  id         :bigint           not null, primary key
#  address    :string
#  city       :string
#  country    :string
#  name       :string
#  state      :string
#  street     :string
#  zip        :string
#  zipCode    :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  order_id   :integer
#  user_id    :bigint           not null
#
# Indexes
#
#  index_shipping_addresses_on_user_id  (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_id => users.id)
#
require "test_helper"

class ShippingAddressTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end

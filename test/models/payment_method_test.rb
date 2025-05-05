# == Schema Information
#
# Table name: payment_methods
#
#  id             :bigint           not null, primary key
#  cardNumber     :string
#  cvv            :string
#  expirationDate :string
#  method_type    :string
#  created_at     :datetime         not null
#  updated_at     :datetime         not null
#  order_id       :integer
#  user_id        :bigint           not null
#
# Indexes
#
#  index_payment_methods_on_user_id  (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_id => users.id)
#
require "test_helper"

class PaymentMethodTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end

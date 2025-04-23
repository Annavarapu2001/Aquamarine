# == Schema Information
#
# Table name: purchases
#
#  id                  :bigint           not null, primary key
#  orderID             :string
#  status              :string
#  created_at          :datetime         not null
#  updated_at          :datetime         not null
#  car_id              :bigint           not null
#  payment_method_id   :bigint           not null
#  shipping_address_id :bigint           not null
#  user_id             :bigint           not null
#
# Indexes
#
#  index_purchases_on_car_id               (car_id)
#  index_purchases_on_payment_method_id    (payment_method_id)
#  index_purchases_on_shipping_address_id  (shipping_address_id)
#  index_purchases_on_user_id              (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (car_id => cars.id)
#  fk_rails_...  (payment_method_id => payment_methods.id)
#  fk_rails_...  (shipping_address_id => shipping_addresses.id)
#  fk_rails_...  (user_id => users.id)
#
class Purchase < ApplicationRecord
  belongs_to :user
  belongs_to :car
  belongs_to :shipping_address
  belongs_to :payment_method
end

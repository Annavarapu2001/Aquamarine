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
class Order < ApplicationRecord
  belongs_to :user
  belongs_to :car, optional: true
  belongs_to :shipping_address, optional: true

  has_many :purchases
  has_many :order_items
  has_many :cars, through: :order_items

  # REMOVE this:
  # belongs_to :payment_method
end
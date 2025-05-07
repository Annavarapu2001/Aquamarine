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
class ShippingAddress < ApplicationRecord
  belongs_to :user
  belongs_to :order, optional: true
  has_many :orders
  validates :street, :city, :zipCode, :country, presence: true
 
  def full_address
    [street, city, zipCode, country].compact.join(", ")
  end
end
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
class Car < ApplicationRecord
    has_many :cart_items
    has_many :wishlist_items
    has_many :purchases
    has_many :event_registrations
    has_many :event_votes
end

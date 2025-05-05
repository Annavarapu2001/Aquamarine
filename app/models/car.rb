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
class Car < ApplicationRecord
    has_many :votes
    has_many :cart_items
    has_many :wishlist_items
    has_many :purchases
    has_many :event_registrations
    has_many :event_votes
    has_many :order_items
    belongs_to :user, optional: true
    has_many :comments, dependent: :destroy
    has_many :ratings, dependent: :destroy
    scope :purchased, -> { where(purchased: true) }
  end

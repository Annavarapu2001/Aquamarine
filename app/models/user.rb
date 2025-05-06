# frozen_string_literal: true

# == Schema Information
#
# Table name: users
#
#  id                     :bigint           not null, primary key
#  admin                  :boolean          default(FALSE)
#  email                  :string           default(""), not null
#  encrypted_password     :string           default(""), not null
#  remember_created_at    :datetime
#  reset_password_sent_at :datetime
#  reset_password_token   :string
#  username               :string
#  created_at             :datetime         not null
#  updated_at             :datetime         not null
#
# Indexes
#
#  index_users_on_email                 (email) UNIQUE
#  index_users_on_reset_password_token  (reset_password_token) UNIQUE
#
class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
        :recoverable, :rememberable, :validatable

  # your existing associations…
  has_one :cart
  has_one :wishlist
  has_many :purchases
  has_many :shipping_addresses, dependent: :destroy
  has_many :payment_methods
  has_many :feedbacks, dependent: :destroy
  has_many :event_registrations
  has_many :event_votes
  has_many :orders
  has_many :order_items, through: :orders
  has_many :events
  has_many :registrations
  has_many :cars
  has_many :votes
  has_many :comments, dependent: :destroy
  has_many :purchased_cars, through: :order_items, source: :car
end



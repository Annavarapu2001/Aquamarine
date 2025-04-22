class Purchase < ApplicationRecord
  belongs_to :user
  belongs_to :car
  belongs_to :shipping_address
  belongs_to :payment_method
end

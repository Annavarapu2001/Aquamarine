# == Schema Information
#
# Table name: wishlist_items
#
#  id          :bigint           not null, primary key
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#  car_id      :bigint           not null
#  wishlist_id :bigint           not null
#
# Indexes
#
#  index_wishlist_items_on_car_id       (car_id)
#  index_wishlist_items_on_wishlist_id  (wishlist_id)
#
# Foreign Keys
#
#  fk_rails_...  (car_id => cars.id)
#  fk_rails_...  (wishlist_id => wishlists.id)
#
require "test_helper"

class WishlistItemTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end

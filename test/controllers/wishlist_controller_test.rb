require "test_helper"

class WishlistControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @car = cars(:one)
    sign_in_as(@user)

    @wishlist = @user.wishlist || Wishlist.create!(user: @user)
    @cart = @user.cart || Cart.create!(user: @user)
  end

  test "should get index" do
    get wishlist_url
    assert_response :success
  end

test "should add item to wishlist" do
  post add_item_wishlist_url, params: { car_id: @car.id }
  @wishlist.reload

  assert_equal 1, @wishlist.wishlist_items.count
  assert_redirected_to wishlist_url
end


  test "should remove item from wishlist" do
    @wishlist.wishlist_items.create!(car: @car)

    assert_difference("@wishlist.wishlist_items.count", -1) do
      delete remove_item_wishlist_url, params: { car_id: @car.id }
    end
    assert_redirected_to wishlist_url
  end

test "should move item from wishlist to cart" do
  @wishlist.wishlist_items.create!(car: @car)

  post move_to_cart_wishlist_url, params: { car_id: @car.id }
  @cart.reload

  assert_equal 1, @cart.cart_items.count
  assert_redirected_to wishlist_url
end

end

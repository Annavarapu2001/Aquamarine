require "test_helper"

class WishlistControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @car = cars(:one)
    sign_in_as(@user)
  end

  test "should get index" do
    get wishlist_url
    assert_response :success
  end

  test "should remove item from wishlist" do
    delete remove_item_wishlist_url, params: { car_id: @car.id }
    assert_response :redirect
  end
end

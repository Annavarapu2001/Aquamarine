require "test_helper"

class WishlistControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get wishlist_index_url
    assert_response :success
  end

  test "should get add_item" do
    get wishlist_add_item_url
    assert_response :success
  end

  test "should get remove_item" do
    get wishlist_remove_item_url
    assert_response :success
  end

  test "should get move_to_cart" do
    get wishlist_move_to_cart_url
    assert_response :success
  end
end

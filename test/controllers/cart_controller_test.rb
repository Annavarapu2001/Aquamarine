require "test_helper"

class CartControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @car = cars(:one)
    sign_in_as(@user)
  end

  test "should get cart index" do
    get cart_url
    assert_response :success
  end

  test "should add item to cart" do
    post add_item_cart_url, params: { car_id: @car.id }
    assert_redirected_to cart_url
  end

  test "should remove item from cart" do
    # Add item before attempting removal
    post add_item_cart_url, params: { car_id: @car.id }
    delete remove_item_cart_url, params: { car_id: @car.id }
    assert_redirected_to cart_url
  end

  test "should update quantity in cart" do
    # Add item before attempting update
    post add_item_cart_url, params: { car_id: @car.id }
    patch update_quantity_cart_url, params: { car_id: @car.id, quantity: 2 }
    assert_redirected_to cart_url
  end
end

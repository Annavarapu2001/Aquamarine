require "test_helper"

class OrdersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    sign_in_as(@user)
  end

  test "should get checkout" do
    get checkout_url
    assert_response :success
  end

  test "should get order history" do
    get order_history_url
    assert_response :success
  end

  test "should create order" do
    assert_difference("Order.count") do
      post orders_url, params: {
        order: {
          total_amount: 100.00,
          user_id: @user.id
        }
      }
    end
    assert_response :redirect
  end
end

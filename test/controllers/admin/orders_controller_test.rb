require "test_helper"

class Admin::OrdersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
    @order = orders(:one)
    sign_in_as(@admin)
  end

  test "should get index" do
    get admin_orders_url
    assert_response :success
  end

  test "should show order" do
    get admin_order_url(@order)
    assert_response :success
  end
end

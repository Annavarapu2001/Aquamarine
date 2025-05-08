require "test_helper"

class CarsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @car = cars(:one)
    @user = users(:one)
    sign_in_as(@user)
  end

  test "should get index" do
    get cars_url
    assert_response :success
  end

  test "should show car" do
    get car_url(@car)
    assert_response :success
  end
end

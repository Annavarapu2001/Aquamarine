require "test_helper"

class Api::V1::CarsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @car = cars(:one)
  end

  test "should get index" do
    get api_v1_cars_url
    assert_response :success
  end

  test "should show car" do
    get api_v1_car_url(@car)
    assert_response :success
  end
end

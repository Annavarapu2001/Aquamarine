require "test_helper"

class Admin::CarsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)  # Ensure this exists in users.yml
    sign_in_as(@admin)      # Use your existing helper
  end

  test "should get index" do
    get admin_cars_url
    assert_response :success
  end

  test "should update car" do
    car = cars(:one)
    patch admin_car_url(car), params: { car: { price: 9999 } }
    assert_redirected_to admin_cars_url
    car.reload
    assert_equal 9999, car.price
  end
end

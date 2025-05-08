require "test_helper"

class ShippingAddressesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    sign_in_as(@user)
  end

  test "should create shipping address" do
    assert_difference("ShippingAddress.count") do
      post shipping_addresses_url, params: {
  shipping_address: {
    user_id: users(:one).id,
    name: "Test",
    address: "123 Road",
    city: "Testville",
    state: "CA",
    zip: "12345",
    country: "USA"
  }
}
end
    assert_response :redirect
  end
end

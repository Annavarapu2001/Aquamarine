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
          street: "123 Main St",
          city: "Memphis",
          zipCode: "38152",
          country: "USA"
        }
      }
    end

    assert_redirected_to shipping_addresses_path
  end
end
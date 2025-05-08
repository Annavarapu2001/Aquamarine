require "test_helper"

class PaymentMethodsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    sign_in_as(@user)
  end

  test "should get new" do
    get new_payment_method_url
    assert_response :success
  end
  
  test "should create payment method" do
    assert_difference("PaymentMethod.count") do
      post payment_methods_url, params: {
        payment_method: {
          cardNumber: "4111111111111111",
          cvv: "123",
          expirationDate: "12/25",
          method_type: "Credit Card",
          user_id: users(:one).id
        }
      }
    end
    assert_response :redirect
  end
end  
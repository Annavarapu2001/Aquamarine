require "test_helper"

class RegistrationsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @event = events(:one)
    sign_in_as(@user)
  end

  test "should create registration" do
    assert_difference("Registration.count") do
      post registrations_url, params: {
  registration: {
    user_id: users(:one).id,
    car_id: cars(:one).id,
    event_id: events(:one).id
  }
}
    end
    assert_response :redirect
  end
end

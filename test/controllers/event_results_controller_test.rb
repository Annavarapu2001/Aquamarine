require "test_helper"

class EventResultsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    sign_in_as(@user)
  end

  test "should get index" do
    get event_results_url
    assert_response :success
  end
end

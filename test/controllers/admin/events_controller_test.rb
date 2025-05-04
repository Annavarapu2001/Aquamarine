require "test_helper"

class Admin::EventsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get admin_events_index_url
    assert_response :success
  end

  test "should get approve" do
    get admin_events_approve_url
    assert_response :success
  end
end

require "test_helper"

class Admin::EventsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
    @event = events(:pending_event)
    sign_in_as(@admin)
  end

  test "should get index" do
    get admin_events_url
    assert_response :success
  end

  test "should approve event" do
    patch approve_admin_event_url(@event)
    assert_redirected_to admin_events_url
  end

  test "should reject event" do
    patch reject_admin_event_url(@event)
    assert_redirected_to admin_events_url
  end
end

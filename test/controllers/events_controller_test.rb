
require "test_helper"

class Api::V1::EventsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @event = events(:one)
  end

  test "should get index" do
    get api_v1_events_url
    assert_response :success
  end

  test "should show event" do
    get api_v1_event_url(@event)
    assert_response :success
  end
end

require "test_helper"

class EventResultsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get event_results_index_url
    assert_response :success
  end
end

require "test_helper"

class Admin::FeedbacksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
    @feedback = feedbacks(:one) # Make sure this fixture exists
    sign_in_as(@admin)
  end

  test "should get index" do
    get admin_feedbacks_url
    assert_response :success
    assert_select "h1", "Event Feedbacks"
  end

  test "should delete feedback" do
    assert_difference("Feedback.count", -1) do
      delete admin_feedback_path(@feedback)
    end
    assert_redirected_to admin_feedbacks_path
  end
end

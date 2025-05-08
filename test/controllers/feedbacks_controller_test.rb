require "test_helper"

class FeedbacksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @event = events(:one)
    sign_in_as(@user)
  end

  test "should create feedback" do
    assert_difference("Feedback.count") do
      post feedbacks_url, params: {
        feedback: {
          comment: "Great event!",
          event_id: @event.id
        }
      }
    end
    assert_redirected_to root_path
  end
end

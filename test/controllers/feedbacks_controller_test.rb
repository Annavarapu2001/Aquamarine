require "test_helper"

class FeedbacksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @purchase = purchases(:one) # Make sure this purchase belongs to @user
    sign_in_as(@user)
  end

  test "should create feedback" do
    assert_difference("Feedback.count") do
      post feedbacks_url, params: {
        feedback: {
          rating: 4,
          comment: "Nice purchase!",
          purchase_id: @purchase.id
        }
      }
    end
    assert_redirected_to feedbacks_path
  end
end

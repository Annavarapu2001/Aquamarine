require "test_helper"

class CommentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @car = cars(:one)
    @comment = comments(:one)  # Ensure this exists in fixtures
    sign_in_as(@user)
  end

  test "should create comment" do
    post car_comments_url(@car), params: {
      comment: {
        content: "Nice car!",
        user_id: @user.id
      }
    }
    assert_response :redirect
  end

  test "should destroy comment" do
    delete car_comment_url(@car, @comment)
    assert_response :redirect
  end
end

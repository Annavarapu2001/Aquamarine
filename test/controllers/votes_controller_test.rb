require "test_helper"

class VotesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @event = events(:one)
    @car = cars(:one)
    @registration = registrations(:one)

    sign_in_as(@user)
  end

  test "should get new" do
    get new_vote_url
    assert_response :success
  end

  test "should create vote" do
    assert_difference("Vote.count") do
      post votes_url, params: {
        vote: {
          user_id: @user.id,
          car_id: @car.id,
          event_id: @event.id,
          registration_id: @registration.id
        }
      }
    end
    assert_redirected_to some_expected_path_or_url # Replace with actual path if needed
  end
end

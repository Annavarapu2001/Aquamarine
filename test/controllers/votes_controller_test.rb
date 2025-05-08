require "test_helper"

class VotesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:two)                  # Voter: does NOT own car(:one)
    @car = cars(:one)                    # Car owned by users(:one)
    @event = events(:one)                # Event where car is registered
    @registration = registrations(:one)  # car: one, event: one
    sign_in_as(@user)                    # Simulated login helper
  end

  test "should get new vote page" do
    get new_vote_url
    assert_response :success
  end

  test "should create vote" do
    # Clean up any previous votes to avoid false failure
    Vote.where(user: @user, event: @event).destroy_all

    assert_difference("Vote.count", 1) do
      post votes_url, params: {
        vote: {
          car_id: @car.id,
          event_id: @event.id
        }
      }
    end

    assert_redirected_to events_path
    assert_equal "Your vote has been recorded!", flash[:notice]
  end
end

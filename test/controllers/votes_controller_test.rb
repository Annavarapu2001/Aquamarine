require "test_helper"

class VotesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)                  # voter
    @car = cars(:two)                    # belongs to users(:two)
    @event = events(:two)                # event for the vote
    @registration = registrations(:two)  # car: two, event: two
    sign_in_as(@user)
  end

  test "should get new" do
    get new_vote_url
    assert_response :success
  end

  test "should create vote" do
    # Ensure no prior vote exists
    Vote.where(user: @user, event: @event).destroy_all

    assert_difference("Vote.count") do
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

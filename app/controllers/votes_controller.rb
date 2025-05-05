class VotesController < ApplicationController
  before_action :authenticate_user!

  def new
    @vote = Vote.new
    @events = Event.approved

    if params[:event_id].present?
      @event = Event.find_by(id: params[:event_id])

      if @event
        # Get registered cars for this event, excluding current_user's cars
        @cars = @event.registrations.includes(:car, :user).map(&:car).uniq.reject { |car| car.user_id == current_user.id }
      end
    end
  end

  def create
    car = Car.find_by(id: vote_params[:car_id])
    event_id = vote_params[:event_id]

    # Prevent self-voting
    if car && car.user_id == current_user.id
      redirect_to new_vote_path(event_id: event_id), alert: "You cannot vote for your own car."
      return
    end

    # Prevent duplicate voting
    if Vote.exists?(user_id: current_user.id, event_id: event_id)
      redirect_to events_path, alert: "You have already voted in this event."
      return
    end

    # Find the correct registration for the event and car
    registration = Registration.find_by(car_id: car.id, event_id: event_id)

    unless registration
      redirect_to new_vote_path(event_id: event_id), alert: "Car is not registered for this event."
      return
    end

    @vote = current_user.votes.build(
      event_id: event_id,
      car_id: car.id,
      registration_id: registration.id
    )

    if @vote.save
      redirect_to events_path, notice: "Your vote has been recorded!"
    else
      flash.now[:alert] = "Vote could not be saved."
      render :new
    end
  end

  private

  def vote_params
    params.require(:vote).permit(:event_id, :car_id)
  end
end

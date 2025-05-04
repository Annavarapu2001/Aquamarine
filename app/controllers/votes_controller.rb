class VotesController < ApplicationController
    before_action :authenticate_user!
   
    def new
      if params[:event_id].present?
        @event = Event.find(params[:event_id])
        @cars = Car.joins(:purchases).where(purchases: { event_id: @event.id })
      else
        @events = Event.approved
      end
   
      @vote = Vote.new
    end
   
    def create
      registration = Registration.find_by(user_id: current_user.id, car_id: vote_params[:car_id], event_id: vote_params[:event_id])
    
      unless registration
        redirect_to new_vote_path, alert: 'You must register this car for the event before voting.'
        return
      end
    
      @vote = current_user.votes.build(vote_params.merge(registration_id: registration.id))
    
      if @vote.save
        redirect_to events_path, notice: 'Your vote has been recorded!'
      else
        render :new, alert: 'Vote could not be saved.'
      end
    end
    
   
    private
   
    def vote_params
      params.require(:vote).permit(:event_id, :car_id)
    end
  end
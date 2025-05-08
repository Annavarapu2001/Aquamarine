class EventsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
 
  def index
    @events = Event.approved.where("date >= ?", Date.today).order(date: :asc)
  end
 
  def new
    @event = current_user.events.build
    @last_event = current_user.events.order(created_at: :desc).first
  end
 
  def create
    @event = current_user.events.build(event_params)
    @event.pending!
    if @event.save
      redirect_to events_path, notice: 'Event proposal submitted.'
    else
      render :new
    end
  end
  def completed
    @completed_events = Event.where(voting_closed: true).includes(:winning_car, :feedbacks => :user).order(date: :desc)
  end
  def show
    @event = Event.find(params[:id])
    @registrations = @event.registrations.includes(:car, :user)
  end
  
  def winners
    @events = Event.where(voting_closed: true).where.not(winning_car_id: nil).includes(winning_car: :user).order(updated_at: :desc)
  end
  private
 
  def event_params
    params.require(:event).permit(:title, :description, :date, :location)
  end
end
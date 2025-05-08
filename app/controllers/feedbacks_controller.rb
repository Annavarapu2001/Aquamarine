class FeedbacksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_feedback, only: [:edit, :update, :destroy]
  before_action :load_eligible_events, only: [:new, :create, :edit, :update]
 
  def new
    @feedback = Feedback.new
  end
 
  def create
    @feedback = current_user.feedbacks.build(feedback_params)
    load_eligible_events  # always load this, even on failure
  
    if @feedback.save
      redirect_to root_path, notice: "Thank you for your feedback!"
    else
      render :new, status: :unprocessable_entity
    end
  end
  
 
  def edit
    unless @feedback.user == current_user
      redirect_to root_path, alert: "Not authorized"
    end
  end
 
  def update
    if @feedback.user == current_user
      if @feedback.update(feedback_params)
        redirect_to root_path, notice: "Feedback updated."
      else
        render :edit, status: :unprocessable_entity
      end
    else
      redirect_to root_path, alert: "Not authorized."
    end
  end
 
  def destroy
    if @feedback.user == current_user
      @feedback.destroy
      redirect_to root_path, notice: "Feedback deleted."
    else
      redirect_to root_path, alert: "Not authorized."
    end
  end
 
  private
 
  def feedback_params
    params.require(:feedback).permit(:event_id, :comment)
  end
 
  def set_feedback
    @feedback = Feedback.find(params[:id])
  end
 
  def load_eligible_events
    @events = Event.where(voting_closed: true).where.not(winning_car_id: nil)
  end
end
 
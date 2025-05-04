class FeedbacksController < ApplicationController
  def new
    @feedback = Feedback.new
    @events = Event.approved
    @purchases = current_user.purchases
  end
 
  def create
    @feedback = current_user.feedbacks.build(feedback_params)
    if @feedback.save
      redirect_to root_path, notice: "Thank you for your feedback!"
    else
      render :new
    end
  end
 
  private
 
  def feedback_params
    params.require(:feedback).permit(:event_id, :purchase_id, :comment, :rating)
  end
end

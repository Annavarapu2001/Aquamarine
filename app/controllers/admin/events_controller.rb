class Admin::EventsController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_admin!
 
  def index
    @pending_events = Event.pending.order(created_at: :desc)
    @approved_events = Event.approved.order(created_at: :desc)
    @rejected_events = Event.rejected.order(created_at: :desc)
  end
 
  def approve
    event = Event.find(params[:id])
    deadline = params[:registration_deadline]
    if deadline.present? && event.update(status: :approved, registration_deadline: deadline)
      redirect_to admin_events_path, notice: "Event approved with deadline set."
    else
      redirect_to admin_events_path, alert: "Approval failed. Please check deadline."
    end
  end
  
 
  def reject
    event = Event.find(params[:id])
    event.update(status: :rejected, rejection_reason: params[:rejection_reason])
    redirect_to admin_events_path, alert: "Event rejected."
  end
 
 
  def rejected
    @rejected_events = Event.rejected.order(created_at: :desc)
    render :rejected
  end
  def end_voting
    event = Event.find(params[:id])
 
    # Only end voting if not already closed
    if event.voting_closed?
      redirect_to admin_events_path, alert: "Voting already closed for #{event.title}."
      return
    end
 
    # Count votes and assign the winning car
    winning = Vote.where(event_id: event.id)
                  .group(:car_id)
                  .order('count_id DESC')
                  .count(:id)
                  .first
 
    if winning
      winning_car_id, vote_count = winning
      event.update(voting_closed: true, winning_car_id: winning_car_id)
      redirect_to admin_events_path, notice: "Voting ended! Winner recorded for #{event.title}."
    else
      event.update(voting_closed: true)
      redirect_to admin_events_path, alert: "Voting ended but no votes were cast for #{event.title}."
    end
  end
 
  private
 
  def ensure_admin!
    redirect_to root_path, alert: "Access denied." unless current_user.admin?
  end
end
 
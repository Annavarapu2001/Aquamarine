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
    event.update(status: :approved)
    redirect_to admin_events_path, notice: "Event approved."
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
 
  private
 
  def ensure_admin!
    redirect_to root_path, alert: "Access denied." unless current_user.admin?
  end
end

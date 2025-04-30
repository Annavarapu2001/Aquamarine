class Admin::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :verify_admin

  def index
    @recent_orders = Order.order(created_at: :desc).limit(5)
    @pending_events = Event.where(status: 'pending').limit(5)
  end

  private

  def verify_admin
    redirect_to root_path, alert: 'Access denied' unless current_user.admin?
  end
end
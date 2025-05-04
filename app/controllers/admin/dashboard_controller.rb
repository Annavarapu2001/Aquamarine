class Admin::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :verify_admin

    def index
      # You can show summary stats here if needed
      @total_events = Event.count
      @pending_events = Event.pending.count
      @approved_events = Event.approved.count
      @rejected_events = Event.rejected.count
    end

  private

  def verify_admin
    redirect_to root_path, alert: 'Access denied' unless current_user.admin?
  end
end
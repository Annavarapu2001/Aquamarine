class ApplicationController < ActionController::Base
  before_action :configure_permitted_parameters, if: :devise_controller?
  before_action :load_completed_events_for_nav  
 
  protected
 
  def authenticate_admin!
    unless user_signed_in? && current_user.admin?
      flash[:alert] = "You are not authorized to access this page."
      redirect_to root_path
    end
  end


  protected


  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:username])
    devise_parameter_sanitizer.permit(:account_update, keys: [:username])
  end
 
  private
 
  def load_completed_events_for_nav
    @completed_events = Event.completed
  end


end


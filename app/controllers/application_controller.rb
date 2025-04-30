class ApplicationController < ActionController::Base
    before_action :configure_permitted_parameters, if: :devise_controller?
  
    protected
  
    def authenticate_admin!
      unless user_signed_in? && current_user.admin?
        flash[:alert] = "You are not authorized to access this page."
        redirect_to root_path
      end
    end
  
    # Optional: Allow Devise strong params (if needed)
    def configure_permitted_parameters
      devise_parameter_sanitizer.permit(:sign_up, keys: [:admin])
    end
  end
  
# app/controllers/admin/feedbacks_controller.rb
module Admin
    class FeedbacksController < ApplicationController
      before_action :authenticate_admin!
  
      def index
        @feedbacks_by_event = Feedback.includes(:event).group_by(&:event)
      end
  
      def destroy
        @feedback = Feedback.find(params[:id])
        @feedback.destroy
        redirect_to admin_feedbacks_path, notice: "Feedback deleted."
      end
      private
  
      def authenticate_admin!
        redirect_to root_path, alert: "Access denied." unless current_user.admin?
      end
    end
  end
  
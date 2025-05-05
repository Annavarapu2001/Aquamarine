class CommentsController < ApplicationController
    before_action :authenticate_user!
    before_action :set_car
    before_action :set_comment, only: [:edit, :update, :destroy]
    before_action :check_purchase, only: [:create]
    before_action :check_ownership, only: [:edit, :update, :destroy]
  
    def create
      @comment = @car.comments.build(comment_params)
      @comment.user = current_user
  
      if @comment.save
        redirect_to @car, notice: "Your comment was posted."
      else
        redirect_to @car, alert: "Please fix the errors."
      end
    end
  
    def edit; end
  
    def update
      if @comment.update(comment_params)
        redirect_to @car, notice: "Your comment was updated."
      else
        render :edit, alert: "Update failed."
      end
    end
  
    def destroy
      @comment.destroy
      redirect_to @car, notice: "Your comment was deleted."
    end
  
    private
  
    def set_car
      @car = Car.find(params[:car_id])
    end
  
    def set_comment
      @comment = @car.comments.find(params[:id])
    end
  
    def check_purchase
      unless current_user.orders.joins(:order_items).exists?(car_id: @car.id)
        redirect_to @car, alert: "You can only comment on cars you have purchased." and return
      end
    end
  
    def check_ownership
      unless @comment.user == current_user
        redirect_to @car, alert: "You can only modify your own comment."
      end
    end
  
    def comment_params
      params.require(:comment).permit(:content, :rating)
    end
  end
  
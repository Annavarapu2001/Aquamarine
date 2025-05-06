class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_car
  before_action :ensure_purchased_car!
  before_action :set_comment, only: [:edit, :update, :destroy]
 
  def create
    @comment = @car.comments.build(comment_params.merge(user: current_user))
    if @comment.save
      redirect_to order_history_path, notice: "Review posted!"
    else
      redirect_to order_history_path, alert: @comment.errors.full_messages.to_sentence
    end
  end
 
  def edit
    # renders app/views/comments/edit.html.erb
  end
 
  def update
    if @comment.update(comment_params)
      redirect_to order_history_path, notice: "Review updated!"
    else
      render :edit
    end
  end
 
  def destroy
    @comment.destroy
    redirect_to order_history_path, notice: "Review deleted."
  end
 
  private
 
  def set_car
    @car = Car.find(params[:car_id])
  end
 
  def set_comment
    @comment = @car.comments.find(params[:id])
    redirect_to order_history_path, alert: "Not your review." unless @comment.user == current_user
  end
 
  def ensure_purchased_car!
    purchased = current_user.orders.joins(:order_items).where(order_items: { car_id: @car.id }).exists?
    unless purchased
      redirect_to order_history_path, alert: "You can only review cars you’ve purchased."
    end
  end
 
  def comment_params
    params.require(:comment).permit(:rating, :content)
  end
end
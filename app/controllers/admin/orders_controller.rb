class Admin::OrdersController < ApplicationController
    before_action :authenticate_user!
    before_action :require_admin
 
    def index
      @total_cars_sold = OrderItem.sum(:quantity)
      @cars_sold = Car.joins(:order_items)
                      .select('cars.*, SUM(order_items.quantity) AS total_quantity_sold')
                      .group('cars.id')
    end
 
    private
 
    def require_admin
      unless current_user.admin?
        redirect_to root_path, alert: "Access denied."
      end
    end
  end
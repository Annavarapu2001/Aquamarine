class Admin::OrdersController < ApplicationController
    before_action :authenticate_admin!
 
    def index
        @orders = Order.includes(:user, :car)
        @orders = Order.order(created_at: :desc).limit(20)
    end
end

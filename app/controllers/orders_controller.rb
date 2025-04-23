class OrdersController < ApplicationController
    before_action :authenticate_user!
  
  
    def checkout
      @order = Order.new
    end
  
    def create
      @order = current_user.orders.new(order_params)  # ✅ associate user
    
      if @order.save
        flash[:notice] = "Order placed successfully!"
        redirect_to cart_path
      else
        flash.now[:alert] = "Failed to place the order. Please check the form."
        render :checkout
      end
  
      
  
    end
    
    def history
  
      @orders = current_user.orders
  
    end
  
    private
  
    def order_params
      params.require(:order).permit(
        :shipping_address,
        :payment_method,
        :total_amount,
        :card_name,
        :card_number,
        :cvv,
        :expiry_date
      )
    end
  end
  
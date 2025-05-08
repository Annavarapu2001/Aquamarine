class OrdersController < ApplicationController
  before_action :authenticate_user!
 
  def checkout
    @order = Order.new
    cart = current_user.cart
 
    if cart
      total = cart.cart_items.includes(:car).sum { |item| item.car.price * item.quantity }
      @order.total_amount = total
    end
  end
 
  def create
    @order = current_user.orders.new(order_params.except(:total_amount))
    cart = current_user.cart
  
    if cart
      @order.total_amount = cart.cart_items.includes(:car).sum { |item| item.car.price * item.quantity }
    end
  
    # 🔒 Check stock for every car in cart
    insufficient_item = cart.cart_items.detect { |item| item.quantity > item.car.quantity }
  
    if insufficient_item
      flash[:alert] = "Only #{insufficient_item.car.quantity} left for #{insufficient_item.car.make} #{insufficient_item.car.model}. Please update your cart."
      redirect_to cart_path and return
    end
  
    if @order.save
      cart.cart_items.each do |item|
        @order.order_items.create(car: item.car, quantity: item.quantity)
        item.car.decrement!(:quantity, item.quantity)
        item.car.update(purchased: true, user_id: current_user.id)
      end
        
      cart.cart_items.destroy_all
  
      flash[:notice] = "Order placed successfully!"
      redirect_to order_history_path
    else
      flash.now[:alert] = "Failed to place the order. Please check the form."
      render :checkout
    end
  end
  
 
  def history
    @orders = current_user.orders.includes(order_items: :car)
  end
 
  private
 
  def order_params
    params.require(:order).permit(
      :shipping_address_id,
      :card_name,
      :card_number,
      :cvv,
      :expiry_date,
      :payment_method # stored as a string
    )
  end
end
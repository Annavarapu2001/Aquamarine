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
 
    if @order.save
      cart.cart_items.each do |item|
        # ✅ Create an order item
        @order.order_items.create(car: item.car, quantity: item.quantity)
 
        # ✅ Reduce available stock
        item.car.decrement!(:quantity, item.quantity)
 
        # ✅ Optional: mark car as purchased by user
        item.car.update(purchased: true, user_id: current_user.id)
      end
 
      # ✅ Clear the cart after order is placed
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
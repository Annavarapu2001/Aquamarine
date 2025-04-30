class OrdersController < ApplicationController
  before_action :authenticate_user!

  def checkout
    @order = Order.new

    # Automatically calculate total amount from user's cart
    cart = current_user.cart
    if cart
      total = cart.cart_items.includes(:car).sum { |item| item.car.price * item.quantity }
      @order.total_amount = total
    end
  end

  def create
    @order = current_user.orders.new(order_params.except(:total_amount))

    # Recalculate total server-side to avoid tampering
    cart = current_user.cart
    if cart
      @order.total_amount = cart.cart_items.includes(:car).sum { |item| item.car.price * item.quantity }
    end

    if @order.save
      flash[:notice] = "Order placed successfully!"
      session[:cart] = {}  # ✅ clear cart after success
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
      :card_name,
      :card_number,
      :cvv,
      :expiry_date,
      :total_amount # permitted here only for showing in form, ignored on save
    )
  end
  


end

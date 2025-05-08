class CartController < ApplicationController
  before_action :authenticate_user!
 
  def index
    @cart = current_user.cart || current_user.create_cart
    @cart_items = @cart.cart_items.includes(:car)
    @cart_quantities = @cart_items.map { |ci| [ci.car.id.to_s, ci.quantity] }.to_h
  end
 
  def add_item
    @cart = current_user.cart || current_user.create_cart
    car = Car.find(params[:car_id])
 
    cart_item = @cart.cart_items.find_or_initialize_by(car_id: car.id)
    cart_item.quantity = cart_item.quantity.to_i + 1
    cart_item.save
 
    redirect_to cart_path, notice: "#{car.make} #{car.model} added to cart."
  end
 
  def remove_item
    @cart = current_user.cart
    if @cart
      @cart.cart_items.find_by(car_id: params[:car_id])&.destroy
    end
    redirect_to cart_path, notice: "Item removed from cart."
  end
 
  def update_quantity
    @cart = current_user.cart
    @car = Car.find(params[:car_id])
    cart_item = @cart.cart_items.find_by(car_id: @car.id)
    requested_quantity = params[:quantity].to_i
  
    if cart_item
      if requested_quantity > @car.quantity
        cart_item.update(quantity: @car.quantity)
        flash[:alert] = "Only #{@car.quantity} in stock. Quantity adjusted."
      else
        cart_item.update(quantity: requested_quantity)
        flash[:notice] = "Quantity updated."
      end
    else
      flash[:alert] = "Item not found."
    end
  
    redirect_to cart_path
  end
  
   
  def clear_cart
    cart = current_user.cart
    cart.cart_items.destroy_all
    redirect_to cart_path, notice: "Cart cleared successfully."
  end
  
end
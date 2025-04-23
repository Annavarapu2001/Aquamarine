class WishlistController < ApplicationController
  before_action :authenticate_user!
 
  def index
    @wishlist = current_user.wishlist || current_user.create_wishlist
    @wishlist_items = @wishlist.wishlist_items.includes(:car)
  end
 
  def add_item
    @wishlist = current_user.wishlist || current_user.create_wishlist
    car = Car.find(params[:car_id])
 
    unless @wishlist.wishlist_items.exists?(car_id: car.id)
      @wishlist.wishlist_items.create(car: car)
    end
 
    redirect_to wishlist_path, notice: "#{car.make} #{car.model} added to your Wishlist."
  end
 
  def move_to_cart
    @wishlist = current_user.wishlist
    @cart = current_user.cart || current_user.create_cart
    car = Car.find(params[:car_id])
 
    if @wishlist && @wishlist.wishlist_items.exists?(car_id: car.id)
      # Remove from wishlist
      @wishlist.wishlist_items.find_by(car_id: car.id)&.destroy
 
      # Add to cart (increase quantity if exists)
      cart_item = @cart.cart_items.find_or_initialize_by(car_id: car.id)
      cart_item.quantity = cart_item.quantity.to_i + 1
      cart_item.save
    end
 
    redirect_to wishlist_path, notice: "#{car.make} #{car.model} moved to your cart."
  end
 
  def remove_item
    @wishlist = current_user.wishlist
    if @wishlist
      @wishlist.wishlist_items.find_by(car_id: params[:car_id])&.destroy
    end
    redirect_to wishlist_path, notice: "Item removed from wishlist."
  end
end
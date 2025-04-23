# frozen_string_literal: true

Rails.application.routes.draw do
  get 'wishlist/index'
  get 'wishlist/add_item'
  get 'wishlist/remove_item'
  get 'wishlist/move_to_cart'
 # Shipping Address
 get "/shipping_address/new", to: "shipping_addresses#new", as: "new_shipping_address"
 post "/shipping_address", to: "shipping_addresses#create", as: "shipping_addresses"

 # Payment
 get "/payment/new", to: "payments#new", as: "new_payment"
 post "/payment", to: "payments#create", as: "payments"

  # Wishlist Routes
  get "/wishlist", to: "wishlist#index", as: "wishlist"
  post "/wishlist/add_item", to: "wishlist#add_item", as: "add_item_wishlist"
  post "/wishlist/move_to_cart", to: "wishlist#move_to_cart", as: "move_to_cart_wishlist"
  delete "/wishlist/remove_item", to: "wishlist#remove_item", as: "remove_item_wishlist"
 
 # Admin Routes
 namespace :admin do
   resources :cars, only: [:new, :create, :destroy]
 end
end

# frozen_string_literal: true

Rails.application.routes.draw do
 # Shipping Address
 get "/shipping_address/new", to: "shipping_addresses#new", as: "new_shipping_address"
 post "/shipping_address", to: "shipping_addresses#create", as: "shipping_addresses"

 # Payment
 get "/payment/new", to: "payments#new", as: "new_payment"
 post "/payment", to: "payments#create", as: "payments"


 
 # Admin Routes
 namespace :admin do
   resources :cars, only: [:new, :create, :destroy]
 end
end

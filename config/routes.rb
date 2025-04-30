Rails.application.routes.draw do
  devise_for :users
  root "cars#index"
  resources :cars, only: [:index, :show]

  get "/cart", to: "cart#index", as: "cart"
  post "/cart/add_item", to: "cart#add_item", as: "add_item_cart"
  delete "/cart/remove_item", to: "cart#remove_item", as: "remove_item_cart"
  patch "/cart/update_quantity", to: "cart#update_quantity", as: "update_quantity_cart"

  get "/wishlist", to: "wishlist#index", as: "wishlist"
  post "/wishlist/add_item", to: "wishlist#add_item", as: "add_item_wishlist"
  post "/wishlist/move_to_cart", to: "wishlist#move_to_cart", as: "move_to_cart_wishlist"
  delete "/wishlist/remove_item", to: "wishlist#remove_item", as: "remove_item_wishlist"

  get "/checkout", to: "orders#checkout", as: "checkout"
  post "/orders", to: "orders#create", as: "orders"
  get "/order_history", to: "orders#history", as: "order_history"

  get "/shipping_address/new", to: "shipping_addresses#new", as: "new_shipping_address"
  post "/shipping_address", to: "shipping_addresses#create", as: "shipping_addresses"

  get "/payment/new", to: "payments#new", as: "new_payment"
  post "/payment", to: "payments#create", as: "payments"

  get '/dashboard', to: 'dashboard#index', as: 'dashboard'

  namespace :admin do
    resources :cars
    resources :orders, only: [:index]
    resources :event_proposals, only: [:index] do
      member do
        patch :approve
        patch :update_quantity
      end
    end
  end
end

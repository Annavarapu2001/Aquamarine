Rails.application.routes.draw do
  get 'cart/index'
  get 'cart/add_item'
  get 'cart/remove_item'
  get 'cart/update_quantity'
  get 'cars/index'
  get 'cars/show'
  devise_for :users
  root "cars#index"  # Home page = browse cars
 
  resources :cars, only: [:index, :show]
 
  # Cart Routes
  get "/cart", to: "cart#index", as: "cart"
  post "/cart/add_item", to: "cart#add_item", as: "add_item_cart"
  delete "/cart/remove_item", to: "cart#remove_item", as: "remove_item_cart"
  patch "/cart/update_quantity", to: "cart#update_quantity", as: "update_quantity_cart"
 
  # Wishlist Routes
  get "/wishlist", to: "wishlist#index", as: "wishlist"
  post "/wishlist/add_item", to: "wishlist#add_item", as: "add_item_wishlist"
  post "/wishlist/move_to_cart", to: "wishlist#move_to_cart", as: "move_to_cart_wishlist"
  delete "/wishlist/remove_item", to: "wishlist#remove_item", as: "remove_item_wishlist"
<<<<<<< HEAD

 # Admin Routes
 namespace :admin do
   resources :cars, only: [:new, :create, :destroy]
 end
end
=======
 
 
  # Orders / Checkout
  get "/checkout", to: "orders#checkout", as: "checkout"
  post "/orders", to: "orders#create", as: "orders"
  get "/order_history", to: "orders#history", as: "order_history"
 
 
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
>>>>>>> 2e363a965107aa7f07cad72c7783ba677ffa0296

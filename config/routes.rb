
Rails.application.routes.draw do
  # 🔐 Devise Authentication
  devise_for :users
 
  # 🏠 Root path
  root "cars#index"
  resources :shipping_addresses
 
   
  
  # 🛒 Public Resources
  resources :cars, only: [:index, :show] do
    resources :comments, only: [:create, :edit, :update, :destroy]
  end
  
 
  # 🎉 Events
  resources :events, only: [:index, :new, :create, :show] do
    collection do
      get :winners           # winners_events_path
      get :completed         # completed_events_path
    end
  end
  resources :payment_methods, only: [:new, :create]
  # ✅ Unnested Feedbacks
  resources :feedbacks, only: [:new, :create, :edit, :update, :destroy]
 
  # 📝 Registrations and Votes
  resources :registrations, only: [:new, :create, :destroy]
  resources :votes, only: [:new, :create]
  resources :event_results, only: [:index]
  resources :users, only: [:show]

 
  # 🛒 Cart Routes
  get    "/cart",                 to: "cart#index",           as: "cart"
  post   "/cart/add_item",        to: "cart#add_item",        as: "add_item_cart"
  delete "/cart/remove_item",     to: "cart#remove_item",     as: "remove_item_cart"
  patch  "/cart/update_quantity", to: "cart#update_quantity", as: "update_quantity_cart"
 
  # 🌟 Wishlist Routes
  get    "/wishlist",               to: "wishlist#index",        as: "wishlist"
  post   "/wishlist/add_item",      to: "wishlist#add_item",     as: "add_item_wishlist"
  post   "/wishlist/move_to_cart",  to: "wishlist#move_to_cart", as: "move_to_cart_wishlist"
  delete "/wishlist/remove_item",   to: "wishlist#remove_item",  as: "remove_item_wishlist"
 
  # 💳 Orders, Shipping, Payment
  get  "/checkout",        to: "orders#checkout",  as: "checkout"
  post "/orders",          to: "orders#create",     as: "orders"
  get  "/order_history",   to: "orders#history",    as: "order_history"
 
 
 
 
  get  "/payment/new", to: "payments#new",    as: "new_payment"
  post "/payment",     to: "payments#create", as: "payments"
 
  # 📊 User Dashboard
  get '/dashboard', to: 'dashboard#index', as: 'dashboard'
 
  # 🔧 Admin Namespace
  namespace :admin do
    get '/', to: 'dashboard#index', as: 'dashboard'
 
    resources :cars
    resources :orders, only: [:index]
    resources :feedbacks, only: [:index, :destroy, :show]
    resources :events, only: [:index] do
      member do
        patch :approve
        patch :reject
        patch :end_voting
      end
 
      collection do
        get :approved
        get :pending
        get :rejected
      end
    end
 
    resources :event_proposals, only: [:index] do
      member do
        patch :approve
        patch :update_quantity
      end
    end
  end
 
  # 🌐 Optional API namespace for mobile/frontend use
  namespace :api do
    namespace :v1 do
      get 'cars/index'
      get 'cars/show'
      resources :events, only: [:index, :show]
      resources :cars, only: [:index, :show]
    end
  end
end
 
 
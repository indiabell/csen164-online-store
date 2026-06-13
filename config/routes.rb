Rails.application.routes.draw do
  root "shopper#index"

  resources :products
  resources :carts
  resources :cartitems
  resources :orders
  resources :favorites, only: [:index, :create, :destroy]

  resources :users, only: [:index, :new, :create, :show]

  get "/signup", to: "users#new"
  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"
end
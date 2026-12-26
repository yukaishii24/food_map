Rails.application.routes.draw do
  devise_for :users
  get 'restaurants/index'
  root "restaurants#index"
  resources :restaurants, only: [:index, :new, :create, :show]
  resources :users, only: [:show]
end

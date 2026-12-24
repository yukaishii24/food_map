Rails.application.routes.draw do
  get 'restaurants/index'
  root "restaurants#index"
  resources :restaurants, only: [:index, :new, :create]
  resources :users, only: [:show]
end

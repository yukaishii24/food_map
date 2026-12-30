Rails.application.routes.draw do
  devise_for :users
  get 'restaurants/index'
  root "restaurants#index"
  resources :restaurants, only: [:index, :new, :create]
  resources :reviews, only: [:edit, :update, :destroy]
  resources :users, only: [:show]
end

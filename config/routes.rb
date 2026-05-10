require "sidekiq/web"

Rails.application.routes.draw do
  mount Sidekiq::Web, at: "/sidekiq"
  devise_for :users
  root "home#index"
  resources :tweets
  resources :follows, only: [:create]
end


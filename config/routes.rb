# frozen_string_literal: true

Rails.application.routes.draw do
  post "/signup", to: "users#create"
  post "/login", to: "authentication#login"

  resources :restaurants do
    resources :products, only: %i[index create]
  end
  resources :products, only: %i[index show update destroy]

  resources :orders do
    resources :order_items, only: %i[index create destroy]
  end
end

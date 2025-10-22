Rails.application.routes.draw do
  root "top#main"

  get "top/main"
  get "top/login_form"
  post "top/login"
  get "top/logout"

  resources :users, only: [:index, :new, :create, :destroy]
  resources :tweets, only: [:index, :create, :destroy]

  # ✅ いいね機能のルーティングを追加
  resources :likes, only: [:create, :destroy]
end

Rails.application.routes.draw do
  get "sessions/new"
  get "users/new"
  root "posts#index"

  resources :posts
  resources :posts do
    resources :reviews, only: [:create]
  end

  # 認証
  get  "/signup", to: "users#new"
  post "/signup", to: "users#create"

  get    "/login",  to: "sessions#new"
  post   "/login",  to: "sessions#create"
  delete "/logout", to: "sessions#destroy"
end

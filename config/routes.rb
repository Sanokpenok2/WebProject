Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "pages#home"

  get  "signup",  to: "users#new",         as: :signup
  post "signup",  to: "users#create"

  get    "login",  to: "sessions#new",     as: :login
  post   "login",  to: "sessions#create"
  delete "logout", to: "sessions#destroy", as: :logout

  resource :profile, only: [:show, :new, :create, :edit, :update]

  resources :feed, only: [:index] do
    collection do
      post :pass
    end
  end

  resources :users, only: [] do
    member do
      post :like
    end
  end

  resources :matches, only: [:index]

  resources :chat_rooms, only: [:show], path: "chats" do
    resources :messages, only: [:create]
  end

  resources :games, only: [:index]
end

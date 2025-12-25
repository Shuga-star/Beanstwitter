Rails.application.routes.draw do
  root 'tweets#index'
  resources :perfumes
  resources :taggings, only: [:create]
  # --- [修正点] LikesControllerへのグローバルなルートを追加 ---
  # これが likes_path を生成し、ポリモーフィック関連付けを可能にします。
  resources :likes, only: [:create, :destroy]
  resources :like, only: [:create, :destroy]

  # -------------------------------------------------------------
  resources :books do
    resources :likes, only: [:create, :destroy]
    resources :comments, only: [:create, :destroy]

  end
  resources :tvs do
    resources :likes, only: [:create, :destroy]
    resources :comments, only: [:create, :destroy]

  end
  resources :apps do
    resources :likes, only: [:create, :destroy]
    resources :comments, only: [:create, :destroy]

  end
  resources :others do
    resources :likes, only: [:create, :destroy]
    resources :comments, only: [:create, :destroy]

  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  get 'tweets' => 'tweets#index'
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # Defines the root path route ("/")
  # root "posts#index"
  devise_for :users
end
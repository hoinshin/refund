Rails.application.routes.draw do
  get "info", to: "pages#info"
  get "product", to: "pages#product"
  get "action", to: "pages#action"
  get "together", to: "pages#together"
  get "blog", to: "posts#index"
  resources :posts, only: [ :show ]
  root "home#index"
  get "home/index"
  devise_for :users, controllers: { omniauth_callbacks: "users/omniauth_callbacks" }

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  resources :subscriptions, only: [ :index, :update ]

  namespace :admin do
    resource :dashboard, only: [ :show ]
    root to: "dashboards#show"

    resources :subscriptions, only: [ :index ] do
      member do
        patch :cancel
      end
    end

    resources :posts, except: [ :show ]
    resources :system_logs, only: [ :index ]
  end

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end

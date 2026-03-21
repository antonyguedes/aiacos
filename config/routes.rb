Rails.application.routes.draw do
  root to: "home#index"
  namespace :api do
    post "/intercept", to: "intercept#evaluate"
  end

  namespace :kya do
    root to: "dashboard#index"
    resources :agents do
      resources :policies, except: [:index, :show]
    end
    resources :audit_logs, only: [:index, :show]
    get  "/login",  to: "sessions#new",     as: :login
    post "/login",  to: "sessions#create"
    delete "/logout", to: "sessions#destroy", as: :logout
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
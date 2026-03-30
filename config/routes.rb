Rails.application.routes.draw do
  get "favourites/create"
  get "favourites/destroy"
  get "properties/index"
  get "dashboard/index"
  devise_for :users, controllers: {
    registrations: "users/registrations"
  }

  authenticated :user do
    root to: "dashboard#index", as: :authenticated_root
  end

  root to: redirect('/users/sign_in')
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  get  '/dashboard',    to: 'dashboard#index',   as: :dashboard
  get  '/properties',   to: 'properties#index',  as: :properties
  post '/favourites',   to: 'favourites#create',  as: :favourites
  delete '/favourites/:id', to: 'favourites#destroy', as: :favourite
end

Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  root "pages#home"
  get "about", to: "pages#about"
  resources :articles
  get "up" => "rails/health#show", as: :rails_health_check
  # it will redirect to users controller > new method
  # "signup" is the name in the browser like localhost:3000/signup
  get "signup", to: "users#new"
  # users_path defined to submit a post request, once the form is complete and submitted.
  # post "users", to: "users#create" alternatively,
  # it will get all of the users route (update, delete, show, etc.) then it will exclude the new route
  # since we change the browsing name to "signup" (default name will be "new")
  resources :users, except: [ :new ]
  # it will handle the login view
  get "login", to: "sessions#new"
  # it will handle the form submission of login
  post "login", to: "sessions#create"
  # it will handle the form submission of logout of users
  delete "logout", to: "sessions#destroy"

  resources :categories, except: [ :destroy ]

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end

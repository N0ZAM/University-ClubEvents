Rails.application.routes.draw do
  root "events#index"
  get "/up", to: "health#show"

  get    "/signup",  to: "users#new"
  post   "/signup",  to: "users#create"
  get    "/login",   to: "sessions#new"
  post   "/login",   to: "sessions#create"
  delete "/logout",  to: "sessions#destroy"

  resources :events do
    resources :registrations, only: %i[create destroy]
    member do
      get :attendees
      patch :toggle_registration
    end
  end
end

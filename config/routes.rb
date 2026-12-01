Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  root "pages#home"

  resource :registration, only: %i[new create destroy], path: "sign_up"
  resource :session, only: %i[new create destroy], path: "login"

  resources :check_ins do
    member do
      patch :mark_ready
      get :print
    end
    resources :agenda_items, only: %i[create edit update destroy] do
      patch :move, on: :member
    end
  end
end

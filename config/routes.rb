Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token
  resource :registration, only: %i[new create]
 
  root to: 'vitrine#index'
  get "index", to: "vitrine#index", as: :index
  get "reglement", to: "vitrine#reglement", as: :reglement
  get "staffs", to: "vitrine#staffs", as: :staffs
  get "pilotes", to: "vitrine#pilotes", as: :pilotes
  get "rgpd", to: "vitrine#rgpd", as: :rgpd
  get "login", to: "sessions#new", as: :login

  get "dashboard", to: "dashboard#home"


end

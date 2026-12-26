Rails.application.routes.draw do
  resources :inscriptions, only: [:new, :create], path: "rejoindre", path_names: { new: "" }
 
  root to: 'vitrine#index'
  get "reglement", to: "vitrine#reglement", as: :reglement
  get "staffs", to: "vitrine#staffs", as: :staffs
  get "pilotes", to: "vitrine#pilotes", as: :pilotes
  get "rgpd", to: "vitrine#rgpd", as: :rgpd


end

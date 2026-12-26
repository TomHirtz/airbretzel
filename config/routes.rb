Rails.application.routes.draw do
 
  root to: 'vitrine#index'
  get "reglement", to: "vitrine#reglement", as: :reglement
  get "staffs", to: "vitrine#staffs", as: :staffs
  get "pilotes", to: "vitrine#pilotes", as: :pilotes
  get "rejoindre", to: "vitrine#rejoindre", as: :rejoindre
  get "rgpd", to: "vitrine#rgpd", as: :rgpd


end

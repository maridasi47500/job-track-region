Rails.application.routes.draw do
  resources :liaisonregionsvilles
  devise_for :users, controllers: { registrations: 'users/registrations', sessions: 'users/sessions' }
  resources :modified_data
  resources :data_types
  resources :liaisonoffrecvs
  resources :resumes
  resources :joboffers do
  member do
  get "mescandidatures"
  end
  end
  resources :stays
  resources :periodes
  resources :entreprises
  resources :metiers
  resources :sectors
  resources :villes
  resources :job_board_urls
  resources :regions
  resources :ignore_offers


  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "joboffers#index"
end

Rails.application.routes.draw do
  devise_for :users
  resources :jobs
  # La racine EST le dashboard
  root "jobs#index"
end

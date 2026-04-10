Rails.application.routes.draw do
  resources :properties, only: [:index, :show]
  root 'properties#index'
end

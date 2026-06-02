Rails.application.routes.draw do
  resources :categories, only: [:index, :show, :create, :destroy]
  resources :equipment, only: [:index, :show, :create, :update, :destroy] do
    resources :maintenance_records, only: [:index, :create]
  end
end
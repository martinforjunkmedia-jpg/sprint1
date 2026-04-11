Rails.application.routes.draw do
  # 1. Autenticación
  devise_for :admins
  devise_for :users

  # 2. Recursos
  resources :products
  resources :cart_items, only: [:create]

  # 3. Ruta Raíz (Corregida a minúsculas)
  root to: "home#index" 

  # 4. Salud del sistema
  get "up" => "rails/health#show", as: :rails_health_check
end
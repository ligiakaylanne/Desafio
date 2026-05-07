Rails.application.routes.draw do
  root "users#index"

  resources :users do
    resources :wallet_entries, only: [:new, :create]
  end

  namespace :api do
    resources :users do
      get "wallet/balance", to: "wallets#balance"
      get "wallet/entries", to: "wallets#entries"
      post "wallet/entries", to: "wallets#create_entry"
    end
  end
end
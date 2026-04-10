Rails.application.routes.draw do
  # Trip resources with nested expenses
  resources :trips do
    resources :expenses
  end

  # Authentication routes
  get 'login', to: 'authentication#new'
  post 'login', to: 'authentication#create'
  delete 'logout', to: 'authentication#destroy'

  # User registration routes
  get 'signup', to: 'users#new'
  post 'signup', to: 'users#create'

  root 'trips#index'
end

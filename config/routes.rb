Rails.application.routes.draw do
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
  
  resources :posts, only: %i[show index new create] do
    resources :comments, only: %i[create]
  end

  resources :users, only: %i[show]
  resources :categories, only: %i[show]
end
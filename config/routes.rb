Rails.application.routes.draw do
  resources :employees do
    member do
      get :salary
    end
    collection do
      get :metrics
    end
  end
end

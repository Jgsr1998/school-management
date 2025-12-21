Rails.application.routes.draw do
  devise_for :users
  get "up" => "rails/health#show", as: :rails_health_check
  
  resources :schools, only: [:create]
  resources :courses, only: [:create]
  resources :batches do
    get :classmates, on: :member
  end

  resources :enrollments do
    member do
      patch :approve
      patch :reject
    end
  end

  resources :student_progresses, only: [:show]
end

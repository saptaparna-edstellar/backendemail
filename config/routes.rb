Rails.application.routes.draw do
  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Authentication
  post '/login', to: 'auth#login'

  # Doctor routes
  resources :doctors, only: [] do
    member do
      get :appointments       # GET /doctors/:id/appointments
      post :accept            # POST /doctors/:id/accept
      post :cancel            # POST /doctors/:id/cancel
    end
  end

  # Patient routes
  resources :patients, only: [] do
    collection do
      get :hospitals                        # GET /patients/hospitals
      get 'doctors/:hospital_id', action: :doctors  # GET /patients/doctors/:hospital_id
      post :book_appointment                # POST /patients/book_appointment
    end
  end
end

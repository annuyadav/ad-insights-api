Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      get '/ad/:campaign_id/clicks', to: 'ads#clicks'
    end
  end
end

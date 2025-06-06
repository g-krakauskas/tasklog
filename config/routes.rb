Rails.application.routes.draw do
  resources :entries

  root to: "entries#index" #goes to entries controller, then finds the index action and route to that.
end

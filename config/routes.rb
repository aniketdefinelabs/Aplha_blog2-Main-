Rails.application.routes.draw do
  resources :articles

  get "deletePage", to: "articles#deletePage"
end

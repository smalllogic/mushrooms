Rails.application.routes.draw do
  devise_for :users
  
  resources :subscribers, only: [:create]
  
  namespace :admin do
    resources :subscribers, only: [:index, :destroy]
    resources :clinical_use_categories
    resources :clinical_uses
    resources :charity_education_categories
    resources :charity_educations
    get "/", to: "dashboard#index"
    resources :article_categories
    resources :articles
    resources :species_categories
    resources :species
    resources :mushroom_source_categories
    resources :mushroom_sources
    resources :processing_industry_categories
    resources :processing_industries
    resources :testing_quality_categories
    resources :testing_qualities
    resources :traditional_use_categories
    resources :traditional_uses
  end

  resources :articles, only: [:index, :show], param: :slug
  resources :species, only: [:index, :show], path: 'species-library', param: :slug
  resources :mushroom_sources, only: [:index, :show], path: 'mushrooms-and-sources', param: :slug
  resources :processing_industries, only: [:index, :show], path: 'processing-and-industry', param: :slug
  resources :testing_qualities, only: [:index, :show], path: 'testing-and-quality', param: :slug
  resources :traditional_uses, only: [:index, :show], path: 'traditional-use', param: :slug
  resources :clinical_uses, only: [:index, :show], path: 'clinical-use', param: :slug
  resources :charity_educations, only: [:index, :show], path: 'charity-and-education', param: :slug

  # Defines the root path route ("/")
  root "pages#home"
end

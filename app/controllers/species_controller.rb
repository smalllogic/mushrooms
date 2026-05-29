class SpeciesController < ApplicationController
  def index
    @species = Species.all.includes(:species_category).order(created_at: :desc)
  end

  def show
    @species = Species.find_by_id_or_slug!(params[:slug] || params[:id])
    set_meta_tags(
      title: @species.meta_title.presence || @species.title,
      description: @species.meta_description.presence || @species.summary,
      keywords: @species.meta_keywords.presence
    )
  end
end

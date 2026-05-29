class MushroomSourcesController < ApplicationController
  def index
    @mushroom_sources = MushroomSource.all.includes(:mushroom_source_category).order(created_at: :desc)
  end

  def show
    @mushroom_source = MushroomSource.find_by_id_or_slug!(params[:slug] || params[:id])
    set_meta_tags(
      title: @mushroom_source.meta_title.presence || @mushroom_source.title,
      description: @mushroom_source.meta_description.presence || @mushroom_source.summary,
      keywords: @mushroom_source.meta_keywords.presence
    )
  end
end

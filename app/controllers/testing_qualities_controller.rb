class TestingQualitiesController < ApplicationController
  def index
    @testing_qualities = TestingQuality.all.includes(:testing_quality_category).order(created_at: :desc)
  end

  def show
    @testing_quality = TestingQuality.find_by_id_or_slug!(params[:slug] || params[:id])
    set_meta_tags(
      title: @testing_quality.meta_title.presence || @testing_quality.title,
      description: @testing_quality.meta_description.presence || @testing_quality.summary,
      keywords: @testing_quality.meta_keywords.presence
    )
  end
end

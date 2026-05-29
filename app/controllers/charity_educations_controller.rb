class CharityEducationsController < ApplicationController
  def index
    @charity_educations = CharityEducation.all.order(created_at: :desc)
  end

  def show
    @charity_education = CharityEducation.find_by_id_or_slug!(params[:slug] || params[:id])
    set_meta_tags(
      title: @charity_education.meta_title.presence || @charity_education.title,
      description: @charity_education.meta_description.presence || @charity_education.summary,
      keywords: @charity_education.meta_keywords.presence
    )
  end
end

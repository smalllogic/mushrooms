class ProcessingIndustriesController < ApplicationController
  def index
    @processing_industries = ProcessingIndustry.all.includes(:processing_industry_category).order(created_at: :desc)
  end

  def show
    @processing_industry = ProcessingIndustry.find_by_id_or_slug!(params[:slug] || params[:id])
    set_meta_tags(
      title: @processing_industry.meta_title.presence || @processing_industry.title,
      description: @processing_industry.meta_description.presence || @processing_industry.summary,
      keywords: @processing_industry.meta_keywords.presence
    )
  end
end

class TraditionalUsesController < ApplicationController
  def index
    @traditional_uses = TraditionalUse.all.order(created_at: :desc)
  end

  def show
    @traditional_use = TraditionalUse.find_by_id_or_slug!(params[:slug] || params[:id])
    set_meta_tags(
      title: @traditional_use.meta_title.presence || @traditional_use.title,
      description: @traditional_use.meta_description.presence || @traditional_use.summary,
      keywords: @traditional_use.meta_keywords.presence
    )
  end
end

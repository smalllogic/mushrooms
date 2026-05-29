class ClinicalUsesController < ApplicationController
  def index
    @clinical_uses = ClinicalUse.all.order(created_at: :desc)
  end

  def show
    @clinical_use = ClinicalUse.find_by_id_or_slug!(params[:slug] || params[:id])
    set_meta_tags(
      title: @clinical_use.meta_title.presence || @clinical_use.title,
      description: @clinical_use.meta_description.presence || @clinical_use.summary,
      keywords: @clinical_use.meta_keywords.presence
    )
  end
end

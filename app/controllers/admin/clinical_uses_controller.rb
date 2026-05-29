class Admin::ClinicalUsesController < Admin::BaseController
  before_action :set_clinical_use, only: %i[edit update destroy]

  def index
    @clinical_uses = ClinicalUse.all.includes(:clinical_use_category)
  end

  def new
    @clinical_use = ClinicalUse.new
  end

  def create
    @clinical_use = ClinicalUse.new(clinical_use_params)
    if @clinical_use.save
      redirect_to admin_clinical_uses_path, notice: "内容创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @clinical_use.update(clinical_use_params)
      redirect_to admin_clinical_uses_path, notice: "内容更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @clinical_use.destroy
    redirect_to admin_clinical_uses_path, notice: "内容已删除。"
  end

  private

  def set_clinical_use
    @clinical_use = ClinicalUse.find_by_id_or_slug!(params[:id])
  end

  def clinical_use_params
    params.require(:clinical_use).permit(:title, :summary, :content, :clinical_use_category_id, :slug, :meta_title, :meta_description, :meta_keywords)
  end
end

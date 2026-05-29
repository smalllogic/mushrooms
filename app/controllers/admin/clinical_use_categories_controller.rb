class Admin::ClinicalUseCategoriesController < Admin::BaseController
  before_action :set_clinical_use_category, only: %i[edit update destroy]

  def index
    @clinical_use_categories = ClinicalUseCategory.roots.includes(:parent, :children)
  end

  def new
    @clinical_use_category = ClinicalUseCategory.new
  end

  def create
    @clinical_use_category = ClinicalUseCategory.new(clinical_use_category_params)
    if @clinical_use_category.save
      redirect_to admin_clinical_use_categories_path, notice: "分类创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @clinical_use_category.update(clinical_use_category_params)
      redirect_to admin_clinical_use_categories_path, notice: "分类更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @clinical_use_category.destroy
    redirect_to admin_clinical_use_categories_path, notice: "分类已删除。"
  end

  private

  def set_clinical_use_category
    @clinical_use_category = ClinicalUseCategory.find_by_id_or_slug!(params[:id])
  end

  def clinical_use_category_params
    params.require(:clinical_use_category).permit(:name, :slug, :parent_id, :meta_title, :meta_description, :meta_keywords)
  end
end

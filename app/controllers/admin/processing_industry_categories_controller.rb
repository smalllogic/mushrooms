class Admin::ProcessingIndustryCategoriesController < Admin::BaseController
  before_action :set_processing_industry_category, only: %i[edit update destroy]

  def index
    @processing_industry_categories = ProcessingIndustryCategory.roots.includes(:parent, :children)
  end

  def new
    @processing_industry_category = ProcessingIndustryCategory.new
  end

  def create
    @processing_industry_category = ProcessingIndustryCategory.new(processing_industry_category_params)
    if @processing_industry_category.save
      redirect_to admin_processing_industry_categories_path, notice: "分类创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @processing_industry_category.update(processing_industry_category_params)
      redirect_to admin_processing_industry_categories_path, notice: "分类更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @processing_industry_category.destroy
    redirect_to admin_processing_industry_categories_path, notice: "分类已删除。"
  end

  private

  def set_processing_industry_category
    @processing_industry_category = ProcessingIndustryCategory.find_by_id_or_slug!(params[:id])
  end

  def processing_industry_category_params
    params.require(:processing_industry_category).permit(:name, :slug, :parent_id, :meta_title, :meta_description, :meta_keywords)
  end
end

class Admin::TestingQualityCategoriesController < Admin::BaseController
  before_action :set_testing_quality_category, only: %i[edit update destroy]

  def index
    @testing_quality_categories = TestingQualityCategory.roots.includes(:parent, :children)
  end

  def new
    @testing_quality_category = TestingQualityCategory.new
  end

  def create
    @testing_quality_category = TestingQualityCategory.new(testing_quality_category_params)
    if @testing_quality_category.save
      redirect_to admin_testing_quality_categories_path, notice: "分类创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @testing_quality_category.update(testing_quality_category_params)
      redirect_to admin_testing_quality_categories_path, notice: "分类更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @testing_quality_category.destroy
    redirect_to admin_testing_quality_categories_path, notice: "分类已删除。"
  end

  private

  def set_testing_quality_category
    @testing_quality_category = TestingQualityCategory.find_by_id_or_slug!(params[:id])
  end

  def testing_quality_category_params
    params.require(:testing_quality_category).permit(:name, :slug, :parent_id, :meta_title, :meta_description, :meta_keywords)
  end
end

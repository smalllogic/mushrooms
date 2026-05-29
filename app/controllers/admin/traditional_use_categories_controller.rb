class Admin::TraditionalUseCategoriesController < Admin::BaseController
  before_action :set_traditional_use_category, only: %i[edit update destroy]

  def index
    @traditional_use_categories = TraditionalUseCategory.roots.includes(:parent, :children)
  end

  def new
    @traditional_use_category = TraditionalUseCategory.new
  end

  def create
    @traditional_use_category = TraditionalUseCategory.new(traditional_use_category_params)
    if @traditional_use_category.save
      redirect_to admin_traditional_use_categories_path, notice: "分类创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @traditional_use_category.update(traditional_use_category_params)
      redirect_to admin_traditional_use_categories_path, notice: "分类更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @traditional_use_category.destroy
    redirect_to admin_traditional_use_categories_path, notice: "分类已删除。"
  end

  private

  def set_traditional_use_category
    @traditional_use_category = TraditionalUseCategory.find_by_id_or_slug!(params[:id])
  end

  def traditional_use_category_params
    params.require(:traditional_use_category).permit(:name, :slug, :parent_id, :meta_title, :meta_description, :meta_keywords)
  end
end

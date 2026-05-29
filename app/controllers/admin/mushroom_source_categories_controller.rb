class Admin::MushroomSourceCategoriesController < Admin::BaseController
  before_action :set_mushroom_source_category, only: %i[edit update destroy]

  def index
    @mushroom_source_categories = MushroomSourceCategory.roots.includes(:parent, :children)
  end

  def new
    @mushroom_source_category = MushroomSourceCategory.new
  end

  def create
    @mushroom_source_category = MushroomSourceCategory.new(mushroom_source_category_params)
    if @mushroom_source_category.save
      redirect_to admin_mushroom_source_categories_path, notice: "分类创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @mushroom_source_category.update(mushroom_source_category_params)
      redirect_to admin_mushroom_source_categories_path, notice: "分类更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @mushroom_source_category.destroy
    redirect_to admin_mushroom_source_categories_path, notice: "分类已删除。"
  end

  private

  def set_mushroom_source_category
    @mushroom_source_category = MushroomSourceCategory.find_by_id_or_slug!(params[:id])
  end

  def mushroom_source_category_params
    params.require(:mushroom_source_category).permit(:name, :slug, :parent_id, :meta_title, :meta_description, :meta_keywords)
  end
end

class Admin::SpeciesCategoriesController < Admin::BaseController
  before_action :set_species_category, only: %i[edit update destroy]

  def index
    @species_categories = SpeciesCategory.roots.includes(:parent, :children)
  end

  def new
    @species_category = SpeciesCategory.new
  end

  def create
    @species_category = SpeciesCategory.new(species_category_params)
    if @species_category.save
      redirect_to admin_species_categories_path, notice: "分类创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @species_category.update(species_category_params)
      redirect_to admin_species_categories_path, notice: "分类更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @species_category.destroy
    redirect_to admin_species_categories_path, notice: "分类已删除。"
  end

  private

  def set_species_category
    @species_category = SpeciesCategory.find_by_id_or_slug!(params[:id])
  end

  def species_category_params
    params.require(:species_category).permit(:name, :slug, :parent_id, :meta_title, :meta_description, :meta_keywords)
  end
end

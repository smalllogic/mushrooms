class Admin::CharityEducationCategoriesController < Admin::BaseController
  before_action :set_charity_education_category, only: %i[edit update destroy]

  def index
    @charity_education_categories = CharityEducationCategory.roots.includes(:parent, :children)
  end

  def new
    @charity_education_category = CharityEducationCategory.new
  end

  def create
    @charity_education_category = CharityEducationCategory.new(charity_education_category_params)
    if @charity_education_category.save
      redirect_to admin_charity_education_categories_path, notice: "分类创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @charity_education_category.update(charity_education_category_params)
      redirect_to admin_charity_education_categories_path, notice: "分类更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @charity_education_category.destroy
    redirect_to admin_charity_education_categories_path, notice: "分类已删除。"
  end

  private

  def set_charity_education_category
    @charity_education_category = CharityEducationCategory.find_by_id_or_slug!(params[:id])
  end

  def charity_education_category_params
    params.require(:charity_education_category).permit(:name, :slug, :parent_id, :meta_title, :meta_description, :meta_keywords)
  end
end

class Admin::ArticleCategoriesController < Admin::BaseController
  before_action :set_article_category, only: %i[edit update destroy]

  def index
    @article_categories = ArticleCategory.roots.includes(:parent, :children)
  end

  def new
    @article_category = ArticleCategory.new
  end

  def create
    @article_category = ArticleCategory.new(article_category_params)
    if @article_category.save
      redirect_to admin_article_categories_path, notice: "分类创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @article_category.update(article_category_params)
      redirect_to admin_article_categories_path, notice: "分类更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @article_category.destroy
    redirect_to admin_article_categories_path, notice: "分类已删除。"
  end

  private

  def set_article_category
    @article_category = ArticleCategory.find_by_id_or_slug!(params[:id])
  end

  def article_category_params
    params.require(:article_category).permit(:name, :slug, :parent_id, :meta_title, :meta_description, :meta_keywords)
  end
end

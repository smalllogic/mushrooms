class Admin::ArticlesController < Admin::BaseController
  before_action :set_article, only: %i[edit update destroy]

  def index
    @articles = Article.all.includes(:article_category).latest.page(params[:page]).per(20)
  end

  def new
    @article = Article.new
  end

  def create
    @article = Article.new(article_params)
    if @article.save
      redirect_to admin_articles_path, notice: "文章创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @article.update(article_params)
      redirect_to admin_articles_path, notice: "文章更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @article.destroy
    redirect_to admin_articles_path, notice: "文章已删除。"
  end

  private

  def set_article
    @article = Article.find_by_id_or_slug!(params[:id])
  end

  def article_params
    params.require(:article).permit(:title, :summary, :content, :article_category_id, :slug, :meta_title, :meta_description, :meta_keywords, :featured, :tags)
  end
end

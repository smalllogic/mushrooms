class ArticlesController < ApplicationController
  def index
    @featured_articles = Article.featured.limit(3)
    @categories = ArticleCategory.all
    
    @articles = Article.all.includes(:article_category).latest
    
    if params[:search].present?
      @articles = Article.search(params[:search]).includes(:article_category).latest
    end
    
    if params[:category].present?
      category = ArticleCategory.find_by(slug: params[:category])
      @articles = @articles.where(article_category: category) if category
    end
    
    if params[:tag].present?
      @articles = @articles.where("tags ILIKE ?", "%#{params[:tag]}%")
    end

    @articles = @articles.page(params[:page]).per(10)

    # 获取所有标签用于侧边栏展示
    @all_tags = Article.pluck(:tags).compact.flat_map { |t| t.split(',').map(&:strip) }.uniq.first(20)
  end

  def show
    @article = Article.find_by_id_or_slug!(params[:slug] || params[:id])
    set_meta_tags(
      title: @article.meta_title.presence || @article.title,
      description: @article.meta_description.presence || @article.summary,
      keywords: @article.meta_keywords.presence
    )
  end
end

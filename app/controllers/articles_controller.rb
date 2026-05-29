class ArticlesController < ApplicationController
  def index
    @articles = Article.all.includes(:article_category).order(created_at: :desc)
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

class Article < ApplicationRecord
  belongs_to :article_category
  has_rich_text :content

  validates :title, presence: true
  validates :content, presence: true
  validates :slug, presence: true, uniqueness: true
  validate :category_must_be_able_to_have_articles

  scope :featured, -> { where(featured: true) }
  scope :latest, -> { order(created_at: :desc) }

  def self.search(query)
    if query.present?
      where("title ILIKE ? OR summary ILIKE ? OR tags ILIKE ?", "%#{query}%", "%#{query}%", "%#{query}%")
    else
      all
    end
  end

  def tag_list
    tags.to_s.split(',').map(&:strip)
  end

  before_validation :generate_slug
  after_save :mark_category_as_leaf

  def to_param
    slug
  end

  private

  def generate_slug
    self.slug = title.parameterize if slug.blank? && title.present?
  end

  def category_must_be_able_to_have_articles
    if article_category && article_category.children.any?
      errors.add(:article_category, "不能在包含子分类的分类中添加文章")
    end
  end

  def mark_category_as_leaf
    article_category.update(is_leaf: true) if article_category
  end
end

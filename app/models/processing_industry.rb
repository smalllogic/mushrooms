class ProcessingIndustry < ApplicationRecord
  belongs_to :processing_industry_category
  has_rich_text :content

  validates :title, presence: true
  validates :content, presence: true
  validates :slug, presence: true, uniqueness: true
  validate :category_must_be_able_to_have_content

  before_validation :generate_slug
  after_save :mark_category_as_leaf

  def to_param
    slug
  end

  private

  def generate_slug
    self.slug = title.parameterize if slug.blank? && title.present?
  end

  def category_must_be_able_to_have_content
    if processing_industry_category && processing_industry_category.children.any?
      errors.add(:processing_industry_category, "不能在包含子分类的分类中添加内容")
    end
  end

  def mark_category_as_leaf
    processing_industry_category.update(is_leaf: true) if processing_industry_category
  end
end

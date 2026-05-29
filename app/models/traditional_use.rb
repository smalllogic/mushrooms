class TraditionalUse < ApplicationRecord
  belongs_to :traditional_use_category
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
    if traditional_use_category && traditional_use_category.children.any?
      errors.add(:traditional_use_category, "不能在包含子分类的分类中添加内容")
    end
  end

  def mark_category_as_leaf
    traditional_use_category.update(is_leaf: true) if traditional_use_category
  end
end

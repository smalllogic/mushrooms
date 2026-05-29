class CharityEducation < ApplicationRecord
  belongs_to :charity_education_category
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
    if charity_education_category && charity_education_category.children.any?
      errors.add(:charity_education_category, "不能在包含子分类的分类中添加内容")
    end
  end

  def mark_category_as_leaf
    charity_education_category.update(is_leaf: true) if charity_education_category
  end
end

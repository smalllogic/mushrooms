class Species < ApplicationRecord
  belongs_to :species_category
  has_rich_text :content

  validates :title, presence: true
  validates :content, presence: true
  validates :slug, presence: true, uniqueness: true
  validate :category_must_be_able_to_have_species

  before_validation :generate_slug
  after_save :mark_category_as_leaf

  def to_param
    slug
  end

  private

  def generate_slug
    self.slug = title.parameterize if slug.blank? && title.present?
  end

  def category_must_be_able_to_have_species
    if species_category && species_category.children.any?
      errors.add(:species_category, "不能在包含子分类的分类中添加物种")
    end
  end

  def mark_category_as_leaf
    species_category.update(is_leaf: true) if species_category
  end
end

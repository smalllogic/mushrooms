class ProcessingIndustryCategory < ApplicationRecord
  belongs_to :parent, class_name: "ProcessingIndustryCategory", optional: true
  has_many :children, class_name: "ProcessingIndustryCategory", foreign_key: "parent_id", dependent: :destroy
  has_many :processing_industries, dependent: :destroy

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true

  before_validation :generate_slug
  def to_param
    slug
  end

  scope :leaves, -> { where.not(id: ProcessingIndustryCategory.where.not(parent_id: nil).select(:parent_id)) }
  scope :roots, -> { where(parent_id: nil) }

  validate :parent_cannot_be_leaf

  def full_path_name
    path = [name]
    current = self
    while current.parent
      current = current.parent
      path.unshift(current.name)
    end
    path.join(" > ")
  end

  def name_with_depth
    prefix = ""
    current = self
    while current.parent
      prefix += "  "
      current = current.parent
    end
    prefix.empty? ? name : "#{prefix}└─ #{name}"
  end

  def depth
    d = 0
    current = self
    while current.parent
      d += 1
      current = current.parent
    end
    d
  end

  def can_have_children?
    processing_industries.empty?
  end

  private

  def parent_cannot_be_leaf
    if parent && parent.is_leaf
      errors.add(:parent, "不能在已经是叶子分类（已有内容）的分类下创建子分类")
    end
  end

  def generate_slug
    self.slug = name.parameterize if slug.blank? && name.present?
  end
end

class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class

  def self.find_by_id_or_slug!(id_or_slug)
    find_by(id: id_or_slug) || find_by!(slug: id_or_slug)
  end
end

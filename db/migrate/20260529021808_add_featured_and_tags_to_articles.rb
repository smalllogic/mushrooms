class AddFeaturedAndTagsToArticles < ActiveRecord::Migration[8.1]
  def change
    add_column :articles, :featured, :boolean
    add_column :articles, :tags, :string
  end
end

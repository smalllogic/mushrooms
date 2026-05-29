class AddSeoFieldsToArticlesAndCategories < ActiveRecord::Migration[8.1]
  def change
    add_column :articles, :slug, :string
    add_index :articles, :slug, unique: true
    add_column :articles, :meta_title, :string
    add_column :articles, :meta_description, :text
    add_column :articles, :meta_keywords, :string

    add_column :article_categories, :meta_title, :string
    add_column :article_categories, :meta_description, :text
    add_column :article_categories, :meta_keywords, :string
  end
end

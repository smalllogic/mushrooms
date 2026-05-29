class CreateArticleCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :article_categories do |t|
      t.string :name
      t.string :slug
      t.integer :parent_id
      t.boolean :is_leaf, default: false, null: false

      t.timestamps
    end
    add_index :article_categories, :slug
    add_index :article_categories, :parent_id
  end
end

class CreateTraditionalUseCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :traditional_use_categories do |t|
      t.string :name
      t.string :slug
      t.integer :parent_id
      t.boolean :is_leaf
      t.string :meta_title
      t.text :meta_description
      t.string :meta_keywords

      t.timestamps
    end
    add_index :traditional_use_categories, :slug
    add_index :traditional_use_categories, :parent_id
    add_index :traditional_use_categories, :is_leaf
  end
end

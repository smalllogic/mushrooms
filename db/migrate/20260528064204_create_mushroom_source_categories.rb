class CreateMushroomSourceCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :mushroom_source_categories do |t|
      t.string :name
      t.string :slug
      t.integer :parent_id
      t.boolean :is_leaf
      t.string :meta_title
      t.text :meta_description
      t.string :meta_keywords

      t.timestamps
    end
    add_index :mushroom_source_categories, :slug
    add_index :mushroom_source_categories, :parent_id
    add_index :mushroom_source_categories, :is_leaf
  end
end

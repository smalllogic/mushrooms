class CreateMushroomSources < ActiveRecord::Migration[8.1]
  def change
    create_table :mushroom_sources do |t|
      t.string :title
      t.text :summary
      t.text :content
      t.references :mushroom_source_category, null: false, foreign_key: true
      t.string :slug
      t.string :meta_title
      t.text :meta_description
      t.string :meta_keywords

      t.timestamps
    end
    add_index :mushroom_sources, :slug
  end
end

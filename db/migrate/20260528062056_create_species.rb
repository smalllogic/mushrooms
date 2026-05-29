class CreateSpecies < ActiveRecord::Migration[8.1]
  def change
    create_table :species do |t|
      t.string :title
      t.text :summary
      t.text :content
      t.references :species_category, null: false, foreign_key: true
      t.string :slug
      t.string :meta_title
      t.text :meta_description
      t.string :meta_keywords

      t.timestamps
    end
    add_index :species, :slug
  end
end

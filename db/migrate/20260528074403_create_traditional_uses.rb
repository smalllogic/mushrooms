class CreateTraditionalUses < ActiveRecord::Migration[8.1]
  def change
    create_table :traditional_uses do |t|
      t.string :title
      t.text :summary
      t.text :content
      t.references :traditional_use_category, null: false, foreign_key: true
      t.string :slug
      t.string :meta_title
      t.text :meta_description
      t.string :meta_keywords

      t.timestamps
    end
    add_index :traditional_uses, :slug
  end
end

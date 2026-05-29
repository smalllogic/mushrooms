class CreateTestingQualities < ActiveRecord::Migration[8.1]
  def change
    create_table :testing_qualities do |t|
      t.string :title
      t.text :summary
      t.text :content
      t.references :testing_quality_category, null: false, foreign_key: true
      t.string :slug
      t.string :meta_title
      t.text :meta_description
      t.string :meta_keywords

      t.timestamps
    end
    add_index :testing_qualities, :slug
  end
end

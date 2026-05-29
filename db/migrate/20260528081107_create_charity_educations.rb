class CreateCharityEducations < ActiveRecord::Migration[8.1]
  def change
    create_table :charity_educations do |t|
      t.string :title
      t.text :summary
      t.text :content
      t.references :charity_education_category, null: false, foreign_key: true
      t.string :slug
      t.string :meta_title
      t.text :meta_description
      t.string :meta_keywords

      t.timestamps
    end
    add_index :charity_educations, :slug
  end
end

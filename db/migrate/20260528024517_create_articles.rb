class CreateArticles < ActiveRecord::Migration[8.1]
  def change
    create_table :articles do |t|
      t.string :title
      t.text :summary
      t.text :content
      t.references :article_category, null: false, foreign_key: true

      t.timestamps
    end
  end
end

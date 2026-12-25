class CreateReviews < ActiveRecord::Migration[7.1]
  def change
    create_table :reviews do |t|
      t.references :user       , null: false, foreign_key: true
      t.references :restaurant , null: false, foreign_key: true
      t.string :title          , null: false
      t.text :body             , null: false
      t.integer :rating        , null: false
      t.date :visited_date     , null: false
      t.integer :category_id   , null: false
      t.integer :scene_id      , null: false

      t.timestamps
    end
  end
end

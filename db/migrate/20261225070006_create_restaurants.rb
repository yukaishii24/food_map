class CreateRestaurants < ActiveRecord::Migration[7.1]
  def change
    create_table :restaurants do |t|
      t.string :place_id   ,null: false
      t.string :name       ,null: false
      t.string :address    ,null: false
      t.float :latitude    ,null: false
      t.float :longitude   ,null: false
      t.string :website

      t.timestamps
    end
    add_index :restaurants, :place_id, unique: true
  end
end

class CreateProducts < ActiveRecord::Migration[7.2]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.text :description
      t.decimal :price, precision: 10, scale: 2, null: false
      t.references :restaurant, null: false, foreign_key: true

      t.timestamps
    end

    add_index :products, [:restaurant_id, :name]
  end
end

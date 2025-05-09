class CreateCategories < ActiveRecord::Migration[8.0]
  def change
    create_table :categories do |t|
      t.string :name
      t.string :slug
      t.text :description
      t.references :parent, null: false, foreign_key: true
      t.references :store, null: false, foreign_key: true

      t.timestamps
    end
    add_index :categories, :slug, unique: true
  end
end

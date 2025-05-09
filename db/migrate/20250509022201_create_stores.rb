class CreateStores < ActiveRecord::Migration[8.0]
  def change
    create_table :stores do |t|
      t.string :name
      t.string :subdomain
      t.string :custom_domain
      t.string :timezone
      t.string :currency
      t.boolean :active
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
    add_index :stores, :subdomain, unique: true
    add_index :stores, :custom_domain, unique: true
  end
end

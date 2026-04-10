# db/migrate/2023XXXXXXXXXX_create_properties.rb
class CreateProperties < ActiveRecord::Migration[7.0]
  def change
    create_table :properties do |t|
      t.references :agent, null: false, foreign_key: true     
      t.string :title, null: false
      t.text :description      
      t.decimal :price, precision: 15, scale: 2, null: false     
      t.integer :beds, null: false, default: 0
      t.integer :baths, null: false, default: 0     
      t.integer :property_type, null: false, default: 0
      t.integer :status, null: false, default: 0     
      t.string :suburb, null: false
      t.text :internal_notes

      t.timestamps
    end

    # SINGLE COLUMN INDEXES
    add_index :properties, :price
    add_index :properties, :suburb
    add_index :properties, :property_type
    add_index :properties, :title
    
    # COMPOSITE INDEX
    add_index :properties, [:suburb, :price]
  end
end

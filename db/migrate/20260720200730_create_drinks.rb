class CreateDrinks < ActiveRecord::Migration[7.1]
  def change
    create_table :drinks do |t|
      t.string :name
      t.integer :size
      t.integer :sugar_content
      t.string :type
      t.string :country

      t.timestamps
    end
  end
end

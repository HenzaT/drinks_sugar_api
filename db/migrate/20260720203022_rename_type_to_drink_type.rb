class RenameTypeToDrinkType < ActiveRecord::Migration[7.1]
  def change
    rename_column :drinks, :type, :drink_type
  end
end

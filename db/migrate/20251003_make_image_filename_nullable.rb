class MakeImageFilenameNullable < ActiveRecord::Migration[7.0]
  def change
    change_column_null :portfolio_items, :image_filename, true
  end
end

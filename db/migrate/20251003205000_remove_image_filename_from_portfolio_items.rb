class RemoveImageFilenameFromPortfolioItems < ActiveRecord::Migration[7.0]
  def change
    remove_column :portfolio_items, :image_filename, :string
  end
end

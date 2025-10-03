class CreatePortfolioItems < ActiveRecord::Migration[7.0]
  def change
    create_table :portfolio_items do |t|
      t.string :title, null: false
      t.text :description
      t.string :image_filename, null: false
      t.string :alt
      t.string :external_url
      t.integer :position, default: 0, null: false
      t.boolean :featured, default: false, null: false

      t.timestamps
    end

    add_index :portfolio_items, :position
  end
end

class AddDetailsToBeerLogs < ActiveRecord::Migration[8.1]
  def change
    add_column :beer_logs, :brand_name, :string
    add_column :beer_logs, :location_type, :integer
    add_column :beer_logs, :shop_name, :string
    add_column :beer_logs, :bitterness, :integer
    add_column :beer_logs, :sweetness, :integer
    add_column :beer_logs, :acidity, :integer
    add_column :beer_logs, :body, :integer
    add_column :beer_logs, :aroma, :integer
    add_column :beer_logs, :pairing, :string
  end
end

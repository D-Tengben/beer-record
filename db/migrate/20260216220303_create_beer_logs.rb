class CreateBeerLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :beer_logs do |t|
      t.datetime :drunk_at
      t.string :name
      t.integer :amount
      t.string :place
      t.integer :rating
      t.text :comment
      t.string :companion

      t.timestamps
    end
  end
end

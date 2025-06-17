class CreateVehicles < ActiveRecord::Migration[7.2]
  def change
    create_table :vehicles do |t|
      t.string :name # Using a symbol is more conventional than a string for the column name
      t.references :owner, null: false, foreign_key: true
      t.string :type
      t.timestamps
    end
  end
end

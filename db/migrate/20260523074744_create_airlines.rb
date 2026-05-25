class CreateAirlines < ActiveRecord::Migration[8.1]
  def change
    create_table :airlines do |t|
      t.string :name, null: false
      t.string :iata_code, null: false

      t.timestamps
    end
    add_index :airlines, :iata_code, unique: true
  end
end

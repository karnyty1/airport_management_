class CreateFlights < ActiveRecord::Migration[8.1]
  def change
    create_table :flights do |t|
      t.string :flight_number, null: false
      t.references :airline, null: false, foreign_key: true
      t.references :origin_airport, null: false, foreign_key: { to_table: :airports}
      t.references :destination_airport, null: false, foreign_key: { to_table: :airports}

      t.timestamps
    end
    
    add_index :flights, [:flight_number, :airline_id], unique: true
  end
end

class CreateSeats < ActiveRecord::Migration[8.1]
  def change
    create_table :seats do |t|
      t.string :seat_number, null: false
      t.string :cabin_class, null: false
      t.references :aircraft, null: false, foreign_key: true

      t.timestamps
    end
    add_index :seats, [:seat_number, :aircraft_id], unique: true
  end
end

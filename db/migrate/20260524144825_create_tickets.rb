class CreateTickets < ActiveRecord::Migration[8.1]
  def change
    create_table :tickets do |t|
      t.string :status, null: false, default: "booked"
      t.references :booking, null: false, foreign_key: true
      t.references :seat, null: false, foreign_key: true
      t.references :flight_instance, null: false, foreign_key: true

      t.timestamps
    end
    add_index :tickets, [:seat_id, :flight_instance_id], unique: true
  end
end

class CreateBookings < ActiveRecord::Migration[8.1]
  def change
    create_table :bookings do |t|
      t.references :passenger, null: false, foreign_key: true
      t.string :pnr, null: false

      t.timestamps
    end
    add_index :bookings, :pnr, unique: true
  end
end

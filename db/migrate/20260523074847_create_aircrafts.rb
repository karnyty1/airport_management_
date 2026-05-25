class CreateAircrafts < ActiveRecord::Migration[8.1]
  def change
    create_table :aircrafts do |t|
      t.string :model, null: false
      t.string :tail_number,  null: false
      t.integer :total_seats
      t.references :airline, null: false, foreign_key: true

      t.timestamps
    end
    add_index :aircrafts, :tail_number, unique: true
  end
end

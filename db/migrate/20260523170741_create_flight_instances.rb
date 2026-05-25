class CreateFlightInstances < ActiveRecord::Migration[8.1]
  def change
    create_table :flight_instances do |t|
      t.references :aircraft, null: false, foreign_key: true
      t.references :flight, null: false, foreign_key: true
      t.datetime :scheduled_departure_at, null: false
      t.datetime :scheduled_arrival_at, null:false
      t.datetime :actual_departure_at
      t.datetime :actual_arrival_at
      t.string :status, null: false, default: "scheduled"

      t.timestamps
    end
  end
end

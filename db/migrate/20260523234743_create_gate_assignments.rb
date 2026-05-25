class CreateGateAssignments < ActiveRecord::Migration[8.1]
  def change
    create_table :gate_assignments do |t|
      t.datetime :active_from, null: false
      t.datetime :active_to, null: false
      t.references :gate, null: false, foreign_key: true
      t.references :flight_instance, null: false, foreign_key: true

      t.timestamps
    end
  end
end

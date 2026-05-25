class CreatePassengers < ActiveRecord::Migration[8.1]
  def change
    create_table :passengers do |t|
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :document_number, null: false

      t.timestamps
    end
    add_index :passengers, :document_number, unique: true
  end
end

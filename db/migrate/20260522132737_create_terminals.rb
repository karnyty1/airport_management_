class CreateTerminals < ActiveRecord::Migration[8.1]
  def change
    create_table :terminals do |t|
      t.references :airport, null: false, foreign_key: true
      t.string :code, null: false

      t.timestamps
    end
    add_index :terminals, [:code, :airport_id], unique: true
  end
end

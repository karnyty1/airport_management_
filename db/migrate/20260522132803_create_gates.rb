class CreateGates < ActiveRecord::Migration[8.1]
  def change
    create_table :gates do |t|
      t.references :terminal, null: false, foreign_key: true
      t.string :code, null: false

      t.timestamps
    end
    add_index :gates, [:code, :terminal_id], unique: true
  end
end

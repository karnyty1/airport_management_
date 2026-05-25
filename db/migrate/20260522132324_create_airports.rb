class CreateAirports < ActiveRecord::Migration[8.1]
  def change
    create_table :airports do |t|
      t.string :name, null: false
      t.string :code, null: false

      t.timestamps
    end
    add_index :airports, :code, unique: true 

  end
end

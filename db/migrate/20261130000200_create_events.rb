class CreateEvents < ActiveRecord::Migration[8.1]
  def change
    create_table :events do |t|
      t.string :title, null: false
      t.text :description, null: false
      t.string :location, null: false
      t.datetime :starts_at, null: false
      t.integer :capacity, null: false
      t.references :organizer, null: false, foreign_key: { to_table: :users }
      t.timestamps
    end
  end
end

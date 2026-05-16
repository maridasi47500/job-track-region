class CreateStays < ActiveRecord::Migration[8.0]
  def change
    create_table :stays do |t|
      t.references :periode, null: false, foreign_key: true
      t.date :start_date
      t.date :end_date
      t.string :location
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end

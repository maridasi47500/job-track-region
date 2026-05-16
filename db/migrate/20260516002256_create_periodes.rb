class CreatePeriodes < ActiveRecord::Migration[8.0]
  def change
    create_table :periodes do |t|
      t.references :user, null: false, foreign_key: true
      t.references :region, null: false, foreign_key: true
      t.string :name
      t.date :start_date
      t.date :end_date

      t.timestamps
    end
  end
end

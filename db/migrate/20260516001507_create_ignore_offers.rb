class CreateIgnoreOffers < ActiveRecord::Migration[8.0]
  def change
    create_table :ignore_offers do |t|
      t.references :user, null: false, foreign_key: true
      t.references :region, null: false, foreign_key: true
      t.boolean :ignore
      t.date :start_date
      t.date :end_date
      t.string :reason

      t.timestamps
    end
  end
end

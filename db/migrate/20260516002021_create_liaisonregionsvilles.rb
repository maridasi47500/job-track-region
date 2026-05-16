class CreateLiaisonregionsvilles < ActiveRecord::Migration[8.0]
  def change
    create_table :liaisonregionsvilles do |t|
      t.references :region, null: false, foreign_key: true
      t.references :ville, null: false, foreign_key: true

      t.timestamps
    end
  end
end

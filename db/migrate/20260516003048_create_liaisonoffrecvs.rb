class CreateLiaisonoffrecvs < ActiveRecord::Migration[8.0]
  def change
    create_table :liaisonoffrecvs do |t|
      t.references :joboffer, null: false, foreign_key: true
      t.references :resume, null: false, foreign_key: true
      t.string :status
      t.boolean :requires_calendar_change
      t.datetime :applied_at

      t.timestamps
    end
  end
end

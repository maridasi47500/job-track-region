class CreateJoboffers < ActiveRecord::Migration[8.0]
  def change
    create_table :joboffers do |t|
      t.references :company, null: false, foreign_key: true
      t.references :periode, null: false, foreign_key: true
      t.references :metier, null: false, foreign_key: true
      t.references :sector, null: false, foreign_key: true
      t.references :ville, null: false, foreign_key: true
      t.string :title
      t.text :description
      t.integer :salary_min
      t.integer :salary_max
      t.string :contract_type
      t.string :keywords
      t.string :source_url

      t.timestamps
    end
  end
end

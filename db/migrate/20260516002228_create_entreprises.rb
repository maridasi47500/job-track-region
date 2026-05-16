class CreateEntreprises < ActiveRecord::Migration[8.0]
  def change
    create_table :entreprises do |t|
      t.string :name
      t.references :ville, null: false, foreign_key: true
      t.references :sector, null: false, foreign_key: true
      t.string :website

      t.timestamps
    end
  end
end

class AddEntrepriseToJoboffers < ActiveRecord::Migration[8.0]
  def change
    add_reference :joboffers, :entreprise, null: false, foreign_key: true
  end
end

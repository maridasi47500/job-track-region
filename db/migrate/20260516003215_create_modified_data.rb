class CreateModifiedData < ActiveRecord::Migration[8.0]
  def change
    create_table :modified_data do |t|
      t.references :user, null: false, foreign_key: true
      t.string :profile
      t.references :data_type, null: false, foreign_key: true
      t.string :valeur
      t.datetime :expires_at

      t.timestamps
    end
  end
end

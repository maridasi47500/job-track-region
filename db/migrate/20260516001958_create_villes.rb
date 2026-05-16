class CreateVilles < ActiveRecord::Migration[8.0]
  def change
    create_table :villes do |t|
      t.string :name
      t.string :postal_code

      t.timestamps
    end
  end
end

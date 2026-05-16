class CreateDataTypes < ActiveRecord::Migration[8.0]
  def change
    create_table :data_types do |t|
      t.string :name

      t.timestamps
    end
  end
end

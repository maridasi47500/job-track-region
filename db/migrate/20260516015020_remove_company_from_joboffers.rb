class RemoveCompanyFromJoboffers < ActiveRecord::Migration[8.0]
  def change
    remove_reference :joboffers, :company, null: false, foreign_key: true
  end
end

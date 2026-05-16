class CreateResumes < ActiveRecord::Migration[8.0]
  def change
    create_table :resumes do |t|
      t.references :user, null: false, foreign_key: true
      t.references :region, null: false, foreign_key: true
      t.string :title
      t.string :target_job_name
      t.integer :target_salary
      t.text :keywords
      t.text :content

      t.timestamps
    end
  end
end

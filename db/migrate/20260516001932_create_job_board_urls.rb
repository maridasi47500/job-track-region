class CreateJobBoardUrls < ActiveRecord::Migration[8.0]
  def change
    create_table :job_board_urls do |t|
      t.references :region, null: false, foreign_key: true
      t.string :link

      t.timestamps
    end
  end
end

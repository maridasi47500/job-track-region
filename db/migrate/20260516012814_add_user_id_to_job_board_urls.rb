class AddUserIdToJobBoardUrls < ActiveRecord::Migration[8.0]
  def change
    add_reference :job_board_urls, :user, null: false, foreign_key: true
  end
end

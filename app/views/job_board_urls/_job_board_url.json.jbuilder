json.extract! job_board_url, :id, :region_id, :link, :created_at, :updated_at
json.url job_board_url_url(job_board_url, format: :json)

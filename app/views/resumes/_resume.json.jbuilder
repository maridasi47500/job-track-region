json.extract! resume, :id, :user_id, :region_id, :title, :target_job_name, :target_salary, :keywords, :content, :created_at, :updated_at
json.url resume_url(resume, format: :json)

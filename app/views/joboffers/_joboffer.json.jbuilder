json.extract! joboffer, :id, :company_id, :periode_id, :metier_id, :sector_id, :ville_id, :title, :description, :salary_min, :salary_max, :contract_type, :keywords, :source_url, :created_at, :updated_at
json.url joboffer_url(joboffer, format: :json)

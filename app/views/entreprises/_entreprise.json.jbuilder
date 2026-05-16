json.extract! entreprise, :id, :name, :ville_id, :sector_id, :website, :created_at, :updated_at
json.url entreprise_url(entreprise, format: :json)

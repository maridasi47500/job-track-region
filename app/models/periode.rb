class Periode < ApplicationRecord
  belongs_to :user
  belongs_to :region
has_many :resumes
has_many :joboffers
def summary
{ jobs: joboffers.pluck(:title), sectors: joboffers.map{|g|g.sector.name}.uniq, contracts: joboffers.pluck(:contract_type).uniq, cities: joboffers.map{|g|g.ville.name}.uniq, offers_count: joboffers.count }
end
def myname
start_date.to_s+" - "+end_date.to_s+" - "+region.name
end
def self.nextperiode
where(["end_date > ?", Date.today])
end
end

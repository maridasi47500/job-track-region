class Periode < ApplicationRecord
  belongs_to :user
  belongs_to :region
def myname
start_date.to_s+" - "+end_date.to_s+" - "+region.name
end
def self.nextperiode
where(["end_date > ?", Date.today])
end
end

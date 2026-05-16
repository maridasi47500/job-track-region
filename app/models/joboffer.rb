class Joboffer < ApplicationRecord
  belongs_to :entreprise
  belongs_to :periode
  belongs_to :metier
  belongs_to :sector
  belongs_to :ville
has_and_belongs_to_many :resume, :join_table => :liaisonoffrecvs
has_many :liaisonoffrecvs
end

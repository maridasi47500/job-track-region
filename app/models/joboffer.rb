class Joboffer < ApplicationRecord
  belongs_to :entreprise
  belongs_to :periode
  belongs_to :metier
  belongs_to :sector
  belongs_to :ville
end

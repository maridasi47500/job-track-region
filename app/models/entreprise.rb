class Entreprise < ApplicationRecord
  belongs_to :ville
  belongs_to :sector
end

class Region < ApplicationRecord
has_and_belongs_to_many :villes, :join_table => :liaisonregionsvilles
end

class JobBoardUrl < ApplicationRecord
  belongs_to :region
  belongs_to :user
end

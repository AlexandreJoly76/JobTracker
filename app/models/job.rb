class Job < ApplicationRecord
  belongs_to :user
  validates :company, presence: true
  validates :position, presence: true
  validates :status, presence: true
end

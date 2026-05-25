class CheckInCounter < ApplicationRecord
  belongs_to :terminal
  has_many :check_in_assignments

  validates :code, presence: true
  validates :code, uniqueness: { scope: :terminal_id }
end
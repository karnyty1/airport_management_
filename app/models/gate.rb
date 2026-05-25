class Gate < ApplicationRecord
  belongs_to :terminal
  has_many :gate_assignments
  validates :code, presence: true, uniqueness: {scope: :terminal_id}
end

class Aircraft < ApplicationRecord
  belongs_to :airline
  has_many :seats
  has_many :flight_instances

  validates :tail_number, :model, presence: true
  validates :tail_number, uniqueness: true

  def total_seats
    seats.count
  end
end

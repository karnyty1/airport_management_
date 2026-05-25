class Ticket < ApplicationRecord
  belongs_to :booking
  belongs_to :seat
  belongs_to :flight_instance

  has_one :boarding_pass
  has_many :baggages


  enum :status, {
    booked: "booked",
    checked_in: "checked_in"
  }

  validates :status, presence: true
  validates :seat_id, uniqueness: { scope: :flight_instance_id }
end

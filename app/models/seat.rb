class Seat < ApplicationRecord
  belongs_to :aircraft
  validates :seat_number, presence: true, uniqueness: {scope: :aircraft_id}
  validates :cabin_class, presence: true
  
  enum :cabin_class, {
    economy: "economy",
    business: "business",
    first: "first"
  },prefix: true
end

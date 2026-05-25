class Passenger < ApplicationRecord
	has_many :bookings
  has_many :tickets, through: :bookings
  has_many :baggages, through: :tickets

  validates :first_name, :last_name, :document_number, presence: true
end

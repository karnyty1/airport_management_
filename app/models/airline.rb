class Airline < ApplicationRecord
	has_many :aircrafts 
	has_many :flights
	has_many :seats, through: :aircrafts

	validates :name, :iata_code, presence: true
	validates :iata_code, uniqueness: true
end

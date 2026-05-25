class Airport < ApplicationRecord
	has_many :terminals
	has_many :gates , through: :terminals
	has_many :check_in_counters , through: :terminals

	has_many :flights_as_origin , class_name: "Flight", foreign_key: :origin_airport_id
	has_many :flights_as_destination, class_name: "Flight", foreign_key: :destination_airport_id
	
	validates :code, presence: true, uniqueness: true
	validates :name, presence: true



end

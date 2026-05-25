class Flight < ApplicationRecord
  belongs_to :airline
  
  belongs_to :origin_airport, class_name: "Airport"
  belongs_to :destination_airport, class_name: "Airport"

  has_many :flight_instances

  validates :flight_number,  presence: true
  validates :flight_number,  uniqueness: {scope: :airline_id}

  validate :origin_and_destination_must_be_differ
  
  private

  def origin_and_destination_must_be_differ
    if origin_airport_id == destination_airport_id
      errors.add(:destination_airport, "must be differ from origin")
    end
  end
end
class FlightInstance < ApplicationRecord
  belongs_to :aircraft
  belongs_to :flight

  has_many :gate_assignments      
  has_many :check_in_assignments  
  has_many :tickets     
  

  enum :status, {
    scheduled: "scheduled",
    boarding: "boarding",
    departed: "departed",
    arrived: "arrived",
    delayed: "delayed",
    cancelled: "cancelled"
  }


  validates :scheduled_departure_at, :scheduled_arrival_at, :status , presence: true 
  
  validate :arrival_after_departure
  validate :actual_times_not_before_scheduled


  private

  def arrival_after_departure 
    return unless scheduled_arrival_at && scheduled_departure_at

    if scheduled_arrival_at <= scheduled_departure_at
      errors.add(:scheduled_arrival_at, "must be after departure time")
    end
  end 

  def actual_times_not_before_scheduled
    if actual_departure_at && scheduled_departure_at
      if actual_departure_at < scheduled_departure_at
        errors.add(:actual_departure_at, "can't be earlier than scheduled")
      end
    end

    if actual_arrival_at && scheduled_arrival_at 
      if actual_arrival_at < scheduled_arrival_at
        errors.add(:actual_arrival_at, "can't be earlier than scheduled")
      end 
    end
  end
end
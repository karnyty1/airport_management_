class BoardingPass < ApplicationRecord
  belongs_to :ticket

  validate :ticket_must_be_checked_in

  private  
  
  def ticket_must_be_checked_in
    unless ticket&.checked_in?
      errors.add(:ticket, "Must be checked in")
    end
  end
end

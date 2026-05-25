class Booking < ApplicationRecord
  belongs_to :passenger
  has_many :tickets

  validates :pnr, presence: true, uniqueness: true
end

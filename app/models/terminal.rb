class Terminal < ApplicationRecord
  belongs_to :airport
  has_many :gates
  has_many :check_in_counters

  
  validates :code, presence: true, uniqueness: {scope: :airport_id}
  

end

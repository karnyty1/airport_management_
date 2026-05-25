# Airports
kyiv = Airport.create!(name: "Boryspil International Airport", code: "KBP")
warsaw = Airport.create!(name: "Warsaw Chopin Airport", code: "WAW")
london = Airport.create!(name: "London Heathrow Airport", code: "LHR")

# Terminals
t2 = kyiv.terminals.create!(code: "T2")
t1 = warsaw.terminals.create!(code: "T1")

# Gates
gate_a12 = t2.gates.create!(code: "A12")
gate_b7 = t2.gates.create!(code: "B7")
gate_c3 = t1.gates.create!(code: "C3")

# Check-in counters
counter_c14 = t2.check_in_counters.create!(code: "C14")
counter_c15 = t2.check_in_counters.create!(code: "C15")
counter_d1 = t1.check_in_counters.create!(code: "D1")

# Airlines
mau = Airline.create!(name: "Ukraine International Airlines", iata_code: "PS")
lufthansa = Airline.create!(name: "Lufthansa", iata_code: "LH")

# Aircrafts
aircraft_1 = mau.aircrafts.create!(tail_number: "UR-PSA", model: "Boeing 737-800")
aircraft_2 = mau.aircrafts.create!(tail_number: "UR-PSB", model: "Boeing 737-900")
aircraft_3 = lufthansa.aircrafts.create!(tail_number: "D-AIBB", model: "Airbus A320")

# Seats
aircraft_1.seats.create!(seat_number: "1A", cabin_class: "first")
aircraft_1.seats.create!(seat_number: "1B", cabin_class: "first")
aircraft_1.seats.create!(seat_number: "5A", cabin_class: "business")
aircraft_1.seats.create!(seat_number: "5B", cabin_class: "business")
aircraft_1.seats.create!(seat_number: "12A", cabin_class: "economy")
aircraft_1.seats.create!(seat_number: "12B", cabin_class: "economy")
aircraft_1.seats.create!(seat_number: "20A", cabin_class: "economy")

aircraft_2.seats.create!(seat_number: "1A", cabin_class: "first")
aircraft_2.seats.create!(seat_number: "10A", cabin_class: "business")
aircraft_2.seats.create!(seat_number: "15A", cabin_class: "economy")
aircraft_2.seats.create!(seat_number: "15B", cabin_class: "economy")

aircraft_3.seats.create!(seat_number: "1A", cabin_class: "first")
aircraft_3.seats.create!(seat_number: "8A", cabin_class: "business")
aircraft_3.seats.create!(seat_number: "20A", cabin_class: "economy")
aircraft_3.seats.create!(seat_number: "20B", cabin_class: "economy")

# Flights (reusable routes)
ps101 = Flight.create!(
  flight_number: "PS101",
  airline: mau,
  origin_airport: kyiv,
  destination_airport: warsaw
)

ps202 = Flight.create!(
  flight_number: "PS202",
  airline: mau,
  origin_airport: kyiv,
  destination_airport: london
)

lh500 = Flight.create!(
  flight_number: "LH500",
  airline: lufthansa,
  origin_airport: warsaw,
  destination_airport: london
)

# Flight instances (specific departures)
now = Time.zone.now

instance_1 = FlightInstance.create!(
  flight: ps101,
  aircraft: aircraft_1,
  scheduled_departure_at: now + 2.hours,
  scheduled_arrival_at: now + 4.hours,
  status: "boarding"
)

instance_2 = FlightInstance.create!(
  flight: ps202,
  aircraft: aircraft_2,
  scheduled_departure_at: now + 5.hours,
  scheduled_arrival_at: now + 8.hours,
  status: "scheduled"
)

instance_3 = FlightInstance.create!(
  flight: lh500,
  aircraft: aircraft_3,
  scheduled_departure_at: now + 6.hours,
  scheduled_arrival_at: now + 8.hours,
  status: "scheduled"
)

# Gate assignments (no overlap per gate)
GateAssignment.create!(
  gate: gate_a12,
  flight_instance: instance_1,
  active_from: now + 1.hour,
  active_to: now + 3.hours
)

GateAssignment.create!(
  gate: gate_b7,
  flight_instance: instance_2,
  active_from: now + 4.hours,
  active_to: now + 6.hours
)

GateAssignment.create!(
  gate: gate_c3,
  flight_instance: instance_3,
  active_from: now + 5.hours,
  active_to: now + 7.hours
)

# Check-in assignments (no overlap per counter)
CheckInAssignment.create!(
  check_in_counter: counter_c14,
  flight_instance: instance_1,
  active_from: now,
  active_to: now + 1.5.hours
)

CheckInAssignment.create!(
  check_in_counter: counter_c15,
  flight_instance: instance_2,
  active_from: now + 2.hours,
  active_to: now + 4.hours
)

# Passengers
ivan = Passenger.create!(first_name: "Ivan", last_name: "Koval", document_number: "AA123456")
maria = Passenger.create!(first_name: "Maria", last_name: "Shevchenko", document_number: "BB654321")
john = Passenger.create!(first_name: "John", last_name: "Smith", document_number: "CC999888")

# Bookings (each has a unique PNR)
booking_1 = Booking.create!(passenger: ivan, pnr: "ABC123")
booking_2 = Booking.create!(passenger: maria, pnr: "DEF456")
booking_3 = Booking.create!(passenger: john, pnr: "GHI789")

# Tickets (seat is unique per flight instance)
ticket_1 = Ticket.create!(
  booking: booking_1,
  flight_instance: instance_1,
  seat: aircraft_1.seats.find_by(seat_number: "12A"),
  status: "checked_in"
)

ticket_2 = Ticket.create!(
  booking: booking_2,
  flight_instance: instance_1,
  seat: aircraft_1.seats.find_by(seat_number: "12B"),
  status: "checked_in"
)

ticket_3 = Ticket.create!(
  booking: booking_3,
  flight_instance: instance_2,
  seat: aircraft_2.seats.find_by(seat_number: "15A"),
  status: "booked"
)

# Boarding passes (only for checked_in tickets)
BoardingPass.create!(ticket: ticket_1)
BoardingPass.create!(ticket: ticket_2)

# Baggage (tag_number is globally unique)
Baggage.create!(ticket: ticket_1, tag_number: "TAG001234", weight_kg: 23.5)
Baggage.create!(ticket: ticket_1, tag_number: "TAG001235", weight_kg: 10.0)
Baggage.create!(ticket: ticket_2, tag_number: "TAG001236", weight_kg: 18.0)

puts "Done! #{Passenger.count} passengers, #{Ticket.count} tickets, #{Flight.count} flights seeded."
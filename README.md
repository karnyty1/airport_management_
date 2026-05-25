# Airport Management System

A Ruby on Rails domain model for managing airport operations.
No UI — focused entirely on data modeling, relationships,
business rules, and validations.

---

## Domain Structure

The system is divided into 3 logical branches:

### 1. Airport Branch
Covers the physical structure of an airport.
- `Airport` → has many `Terminal`s
- `Terminal` → has many `Gate`s and `CheckInCounter`s
- Gates and counters are assigned to flight instances
  with time-based conflict prevention

### 2. Airline Branch
Covers airlines, their aircraft, and flight scheduling.
- `Airline` → has many `Aircraft`s and `Flight`s
- `Aircraft` → has many `Seat`s
- `Flight` — a reusable route (e.g. PS101 Kyiv → Warsaw),
  without specific dates
- `FlightInstance` — a specific departure of a route
  on a given date and time

### 3. Passenger Branch
Covers everything related to a passenger's journey.
- `Passenger` → has many `Booking`s
- `Booking` (identified by a unique PNR) → has many `Ticket`s
- `Ticket` → belongs to a `FlightInstance` and a `Seat`
- `BoardingPass` → issued only when ticket is checked in
- `Baggage` → attached to a ticket, globally unique tag number

---

## Key Design Decisions

**Flight vs FlightInstance**
A `Flight` represents a reusable route between two airports
with no specific datetime. A `FlightInstance` is one actual
departure of that route — with scheduled times, an aircraft,
a status, and resource assignments. This mirrors how real
airlines operate (same flight number runs daily).

**Time-based conflict prevention**
`GateAssignment` and `CheckInAssignment` include a custom
validation that prevents the same gate or counter from being
assigned to overlapping time ranges across different flight
instances. Enforced at the model level.

**BoardingPass creation guard**
A `BoardingPass` can only be created if the associated
ticket has a status of `checked_in`. This is enforced
via a model-level validation.

**cabin_class enum prefix**
The `cabin_class` enum uses `prefix: true` because the value `first`
conflicts with ActiveRecord's built-in `.first` class method.
Helper methods are called as `cabin_class_first?` instead of `first?`.

---

## Key Validations

- `scheduled_arrival_at` must be after `scheduled_departure_at`
- `actual_departure_at` / `actual_arrival_at` cannot be earlier
  than their scheduled counterparts
- Origin and destination airport cannot be the same on a Flight
- Ticket status must be one of: booked, checked_in
- Seat is unique per `FlightInstance` (not just per aircraft)
- Gate and check-in counter cannot have overlapping assignments
- PNR (booking reference) is globally unique
- Baggage `tag_number` is globally unique
- `weight_kg` must be positive

---

## How to Run

```bash
bundle install
rails db:create db:migrate db:seed
```

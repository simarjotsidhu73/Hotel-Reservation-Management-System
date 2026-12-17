# Hotel Reservation Database

MySQL 8.0 project for guests, room types, rooms, bookings and payments. Sample people are fictional. On a fresh empty schema, run `schema.sql`, `sample_data.sql`, `additional_data.sql`, and `booking_procedure.sql` in that order, each once. Then run `queries.sql` in MySQL Workbench. The scripts use the existing `hotel_management` database. Back up existing work first; CREATE TABLE IF NOT EXISTS does not reconcile an incompatible existing schema. The live database already contains the sample records, so do not run the data files again there.

Relationships: one room type has many rooms; one guest and one room each have many bookings; one booking can have many payments. Rates are copied to bookings so later room-type price changes do not change historic bookings. The room/date index supports availability searches.

Availability uses check-in inclusive and check-out exclusive. Run `booking_procedure.sql` once, then use `CALL make_booking(1, 1, '2027-03-01', '2027-03-03');` to create a reservation. The procedure locks the room row, checks overlap and inserts atomically; it serialises competing requests when every booking writer uses it. Direct inserts or updates to bookings bypass this protection: a production deployment should restrict table write privileges and use controlled procedures for changes and cancellations too. The procedure commits its own transaction, so do not call it inside an existing transaction. Payment totals can exceed the stay cost and this is not automatically prevented. Room status represents maintenance, not date-specific occupancy.

The demonstration queries include joins, aggregation, availability and CRUD. The CRUD example uses a transaction and rollback. Adjust example dates as needed.
Design notes: separate guest, room-type, room, booking and payment entities reduce duplicated descriptive data. Each non-key attribute describes its own entity; the booking rate is a deliberate historical price snapshot. Primary keys identify rows, foreign keys connect them, unique constraints prevent duplicate room numbers and guest emails, and checks require positive rates and a valid date range. The room/date index supports searching bookings by room and date; its benefit depends on workload and should be checked with EXPLAIN on larger data.

`test_cases.sql` contains individually runnable negative cases. A valid 1–3 March booking was added to the live database during testing, so the live database has one more booking than a fresh import. `verification.sql` creates a test procedure; run it only once per schema, or run the existing procedure after creating the temporary test table.

Video link: https://youtu.be/VDQVQ6qpBj4?is=FZUTHb0jBxlu5onm

Github link: https://github.com/simarjotsidhu73/Hotel-Reservation-Management-System


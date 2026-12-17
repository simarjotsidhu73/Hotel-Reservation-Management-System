USE hotel_management;
-- Booking details and calculated stay cost
SELECT b.booking_id, CONCAT(g.first_name,' ',g.last_name) AS guest, r.room_number,
 b.check_in,b.check_out,DATEDIFF(b.check_out,b.check_in)*b.nightly_rate AS stay_cost
FROM bookings b JOIN guests g ON g.guest_id=b.guest_id JOIN rooms r ON r.room_id=b.room_id;
-- Rooms free for the half-open interval [10 January, 13 January)
SELECT r.room_number,t.type_name,t.nightly_rate FROM rooms r
JOIN room_types t ON t.room_type_id=r.room_type_id
WHERE r.room_status='available' AND NOT EXISTS (
 SELECT 1 FROM bookings b WHERE b.room_id=r.room_id AND b.booking_status IN ('confirmed','checked_in')
 AND b.check_in < '2027-01-13' AND b.check_out > '2027-01-10');
-- Payment totals and outstanding balances (multiple payments supported)
SELECT b.booking_id, DATEDIFF(b.check_out,b.check_in)*b.nightly_rate AS stay_cost,
 COALESCE(SUM(p.amount),0) AS paid,
 DATEDIFF(b.check_out,b.check_in)*b.nightly_rate-COALESCE(SUM(p.amount),0) AS balance
FROM bookings b LEFT JOIN payments p ON p.booking_id=b.booking_id
GROUP BY b.booking_id,b.check_in,b.check_out,b.nightly_rate;
-- Revenue collected by payment method
SELECT method, COUNT(*) AS payments, SUM(amount) AS collected FROM payments GROUP BY method;
-- CRUD demonstration, rolled back to preserve sample data
START TRANSACTION;
INSERT INTO guests(first_name,last_name,email) VALUES ('Demo','Guest','demo@example.com');
SELECT * FROM guests WHERE email='demo@example.com';
UPDATE guests SET phone='999999' WHERE email='demo@example.com';
DELETE FROM guests WHERE email='demo@example.com';
ROLLBACK;

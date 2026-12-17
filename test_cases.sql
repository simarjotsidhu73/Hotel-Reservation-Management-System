-- Run statements individually. These CALLs should produce errors and leave data unchanged.
USE hotel_management;
CALL make_booking(1,1,'2027-01-11','2027-01-12'); -- overlapping: reject
CALL make_booking(1,1,'2027-01-15','2027-01-15'); -- invalid dates: reject
CALL make_booking(1,4,'2027-03-01','2027-03-03'); -- maintenance: reject
CALL make_booking(1,999,'2027-03-01','2027-03-03'); -- missing room: reject
SELECT booking_id,guest_id,room_id,check_in,check_out,booking_status,nightly_rate FROM bookings ORDER BY booking_id;
SHOW CREATE TABLE bookings;
SHOW INDEX FROM bookings;

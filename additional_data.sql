-- Additional fictional records. Run after sample_data.sql, once.
USE hotel_management;
INSERT INTO guests(first_name,last_name,email,phone) VALUES
('Maya','Patel','maya@example.com','100004'),('Liam','Brown','liam@example.com','100005'),
('Noah','Miller','noah@example.com','100006'),('Emma','Wilson','emma@example.com','100007'),
('Ali','Ahmed','ali@example.com','100008'),('Nina','Roy','nina@example.com','100009'),
('Olivia','Taylor','olivia@example.com','100010');
INSERT INTO rooms(room_number,room_type_id,room_status) VALUES
('103',1,'available'),('104',2,'available'),('105',2,'available'),
('203',3,'available'),('204',1,'available'),('205',3,'available');
INSERT INTO bookings(guest_id,room_id,check_in,check_out,booking_status,nightly_rate)
SELECT g.guest_id,r.room_id,x.check_in,x.check_out,x.booking_status,t.nightly_rate
FROM (
 SELECT 'maya@example.com' email,'103' room_number,DATE('2027-01-15') check_in,DATE('2027-01-18') check_out,'completed' booking_status
 UNION ALL SELECT 'liam@example.com','104','2027-01-20','2027-01-23','confirmed'
 UNION ALL SELECT 'noah@example.com','105','2027-02-02','2027-02-06','confirmed'
 UNION ALL SELECT 'emma@example.com','203','2027-02-10','2027-02-12','confirmed'
 UNION ALL SELECT 'ali@example.com','204','2027-02-14','2027-02-17','confirmed'
 UNION ALL SELECT 'nina@example.com','205','2027-03-04','2027-03-07','confirmed'
 UNION ALL SELECT 'olivia@example.com','102','2027-03-10','2027-03-12','cancelled'
) x JOIN guests g ON g.email=x.email JOIN rooms r ON r.room_number=x.room_number
JOIN room_types t ON t.room_type_id=r.room_type_id;
INSERT INTO payments(booking_id,amount,paid_on,method)
SELECT b.booking_id, DATEDIFF(b.check_out,b.check_in)*b.nightly_rate,
 DATE_SUB(b.check_in, INTERVAL 5 DAY), 'card'
FROM bookings b JOIN guests g ON g.guest_id=b.guest_id
WHERE g.email IN ('maya@example.com','liam@example.com','noah@example.com','emma@example.com','ali@example.com','nina@example.com');

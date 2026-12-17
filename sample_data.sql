-- Run once after schema.sql, only on empty project tables. All people are fictional.
USE hotel_management;
INSERT INTO guests (first_name,last_name,email,phone) VALUES
('Asha','Sharma','asha@example.com','100001'),('John','Lee','john@example.com','100002'),('Sara','Khan','sara@example.com','100003');
INSERT INTO room_types (type_name,capacity,nightly_rate) VALUES ('Single',1,80.00),('Double',2,120.00),('Suite',4,220.00);
INSERT INTO rooms (room_number,room_type_id,room_status) VALUES ('101',1,'available'),('102',2,'available'),('201',3,'available'),('202',2,'maintenance');
INSERT INTO bookings (guest_id,room_id,check_in,check_out,booking_status,nightly_rate) VALUES
(1,1,'2027-01-10','2027-01-13','confirmed',80.00),
(2,2,'2027-01-11','2027-01-15','confirmed',120.00),
(3,3,'2027-02-01','2027-02-03','confirmed',220.00);
INSERT INTO payments (booking_id,amount,paid_on,method) VALUES (1,240.00,'2027-01-01','card'),(2,200.00,'2027-01-02','transfer'),(3,440.00,'2027-01-03','card');

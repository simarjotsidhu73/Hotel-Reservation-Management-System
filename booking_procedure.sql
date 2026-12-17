-- Run after schema.sql. Make reservations through this procedure.
-- The room row is locked until commit, serialising simultaneous requests
-- for the same room when all  use this procedure.
USE hotel_management;
DELIMITER $$
CREATE PROCEDURE make_booking(
 IN p_guest_id INT, IN p_room_id INT, IN p_check_in DATE, IN p_check_out DATE
)
BEGIN
 DECLARE v_room_id INT DEFAULT NULL;
 DECLARE v_status VARCHAR(20);
 DECLARE v_rate DECIMAL(10,2);
 DECLARE v_conflicts INT DEFAULT 0;
 DECLARE EXIT HANDLER FOR SQLEXCEPTION
 BEGIN
   ROLLBACK;
   RESIGNAL;
 END;
 IF p_check_in IS NULL OR p_check_out IS NULL OR p_check_out <= p_check_in THEN
   SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Check-out must be after check-in';
 END IF;
 START TRANSACTION;
 SELECT r.room_id, r.room_status, t.nightly_rate INTO v_room_id, v_status, v_rate
 FROM rooms r JOIN room_types t ON t.room_type_id = r.room_type_id
 WHERE r.room_id = p_room_id FOR UPDATE;
 IF v_room_id IS NULL THEN
   SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Room not found';
 END IF;
 IF v_status <> 'available' THEN
   SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Room is under maintenance';
 END IF;
 SELECT COUNT(*) INTO v_conflicts FROM bookings
 WHERE room_id = p_room_id AND booking_status IN ('confirmed','checked_in')
   AND check_in < p_check_out AND check_out > p_check_in FOR UPDATE;
 IF v_conflicts > 0 THEN
   SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Room already booked for these dates';
 END IF;
 INSERT INTO bookings(guest_id,room_id,check_in,check_out,booking_status,nightly_rate)
 VALUES(p_guest_id,p_room_id,p_check_in,p_check_out,'confirmed',v_rate);
 COMMIT;
END$$
DELIMITER ;

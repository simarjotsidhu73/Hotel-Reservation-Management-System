-- Run once on this setup. Creates a reusable test procedure and a temporary results table.
USE hotel_management;
CREATE TEMPORARY TABLE IF NOT EXISTS test_results (test_name VARCHAR(80), result VARCHAR(100));
TRUNCATE TABLE test_results;
DELIMITER $$
CREATE PROCEDURE run_negative_tests()
BEGIN
 DECLARE msg TEXT;
 BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 msg = MESSAGE_TEXT;
  SET msg = NULL;
  CALL make_booking(1,1,'2027-01-11','2027-01-12');
  INSERT INTO test_results VALUES ('Overlap', IF(msg='Room already booked for these dates','PASS',CONCAT('FAIL: ',COALESCE(msg,'no error'))));
 END;
 BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 msg = MESSAGE_TEXT;
  SET msg = NULL;
  CALL make_booking(1,1,'2027-01-15','2027-01-15');
  INSERT INTO test_results VALUES ('Invalid date', IF(msg='Check-out must be after check-in','PASS',CONCAT('FAIL: ',COALESCE(msg,'no error'))));
 END;
 BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 msg = MESSAGE_TEXT;
  SET msg = NULL;
  CALL make_booking(1,4,'2027-03-01','2027-03-03');
  INSERT INTO test_results VALUES ('Maintenance room', IF(msg='Room is under maintenance','PASS',CONCAT('FAIL: ',COALESCE(msg,'no error'))));
 END;
 BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 msg = MESSAGE_TEXT;
  SET msg = NULL;
  CALL make_booking(1,999,'2027-03-01','2027-03-03');
  INSERT INTO test_results VALUES ('Missing room', IF(msg='Room not found','PASS',CONCAT('FAIL: ',COALESCE(msg,'no error'))));
 END;
END$$
DELIMITER ;
CALL run_negative_tests();
SELECT * FROM test_results;
SELECT (SELECT COUNT(*) FROM guests) guests, (SELECT COUNT(*) FROM rooms) rooms,
 (SELECT COUNT(*) FROM bookings) bookings, (SELECT COUNT(*) FROM payments) payments;
EXPLAIN SELECT * FROM bookings WHERE room_id=1 AND check_in < '2027-01-13' AND check_out > '2027-01-10';

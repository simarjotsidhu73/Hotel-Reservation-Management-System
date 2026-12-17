-- MySQL 8.0. Uses the existing hotel_management schema; does not drop data.
CREATE DATABASE IF NOT EXISTS hotel_management;
USE hotel_management;

CREATE TABLE IF NOT EXISTS guests (
 guest_id INT AUTO_INCREMENT PRIMARY KEY,
 first_name VARCHAR(50) NOT NULL, last_name VARCHAR(50) NOT NULL,
 email VARCHAR(150) NOT NULL UNIQUE, phone VARCHAR(25)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS room_types (
 room_type_id INT AUTO_INCREMENT PRIMARY KEY,
 type_name VARCHAR(50) NOT NULL UNIQUE,
 capacity INT NOT NULL CHECK (capacity > 0),
 nightly_rate DECIMAL(10,2) NOT NULL CHECK (nightly_rate > 0)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS rooms (
 room_id INT AUTO_INCREMENT PRIMARY KEY,
 room_number VARCHAR(10) NOT NULL UNIQUE,
 room_type_id INT NOT NULL,
 room_status ENUM('available','maintenance') NOT NULL DEFAULT 'available',
 FOREIGN KEY (room_type_id) REFERENCES room_types(room_type_id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS bookings (
 booking_id INT AUTO_INCREMENT PRIMARY KEY,
 guest_id INT NOT NULL, room_id INT NOT NULL,
 check_in DATE NOT NULL, check_out DATE NOT NULL,
 booking_status ENUM('confirmed','checked_in','completed','cancelled') NOT NULL DEFAULT 'confirmed',
 nightly_rate DECIMAL(10,2) NOT NULL CHECK (nightly_rate > 0),
 CHECK (check_out > check_in),
 FOREIGN KEY (guest_id) REFERENCES guests(guest_id),
 FOREIGN KEY (room_id) REFERENCES rooms(room_id),
 INDEX idx_room_dates (room_id, check_in, check_out)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS payments (
 payment_id INT AUTO_INCREMENT PRIMARY KEY,
 booking_id INT NOT NULL, amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
 paid_on DATE NOT NULL, method ENUM('cash','card','transfer') NOT NULL,
 FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
) ENGINE=InnoDB;

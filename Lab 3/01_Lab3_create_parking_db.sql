CREATE DATABASE IF NOT EXISTS parking_db;
USE parking_db;


SET FOREIGN_KEY_CHECKS = 0;


DROP TABLE IF EXISTS parking_sessions;
DROP TABLE IF EXISTS cars;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS parking_spaces;
DROP TABLE IF EXISTS tickets;
DROP TABLE IF EXISTS parkings;


SET FOREIGN_KEY_CHECKS = 1;


CREATE TABLE parkings (
    parking_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL,
    total_spaces INT NOT NULL
) ENGINE = INNODB;


CREATE INDEX idx_parkings_name ON parkings(name);


CREATE TABLE tickets (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    ticket_type VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL
) ENGINE = INNODB;


CREATE TABLE parking_spaces (
    space_id INT PRIMARY KEY AUTO_INCREMENT,
    parking_id INT NOT NULL,
    space_number INT NOT NULL,
    is_occupied BOOLEAN DEFAULT FALSE,
    CONSTRAINT FK_spaces_parking FOREIGN KEY (parking_id) REFERENCES parkings(parking_id) ON DELETE CASCADE
) ENGINE = INNODB;


CREATE TABLE clients (
    client_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE
) ENGINE = INNODB;


CREATE INDEX idx_clients_fullname ON clients(full_name);


CREATE TABLE cars (
    car_id INT PRIMARY KEY AUTO_INCREMENT,
    client_id INT NOT NULL,
    license_plate VARCHAR(20) NOT NULL UNIQUE,
    car_model VARCHAR(50),
    CONSTRAINT FK_cars_client FOREIGN KEY (client_id) REFERENCES clients(client_id) ON DELETE CASCADE
) ENGINE = INNODB;


CREATE TABLE parking_sessions (
    session_id INT PRIMARY KEY AUTO_INCREMENT,
    car_id INT NOT NULL,
    space_id INT NOT NULL,
    entry_time DATETIME NOT NULL,
    exit_time DATETIME,
    CONSTRAINT FK_sessions_car FOREIGN KEY (car_id) REFERENCES cars(car_id) ON DELETE CASCADE,
    CONSTRAINT FK_sessions_space FOREIGN KEY (space_id) REFERENCES parking_spaces(space_id) ON DELETE CASCADE
) ENGINE = INNODB;
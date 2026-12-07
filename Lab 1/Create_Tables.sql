DROP DATABASE IF EXISTS parking_db;
CREATE DATABASE parking_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE parking_db;

CREATE TABLE retail_chains (
    chain_id INT AUTO_INCREMENT PRIMARY KEY,
    chain_name VARCHAR(100) NOT NULL,
    office_address VARCHAR(255)
);

CREATE TABLE parkings (
    parking_id INT AUTO_INCREMENT PRIMARY KEY,
    chain_id INT NOT NULL,
    address VARCHAR(255) NOT NULL,
    total_spaces INT NOT NULL,
    CONSTRAINT fk_parkings_chain FOREIGN KEY (chain_id) REFERENCES retail_chains(chain_id) ON DELETE CASCADE
);

CREATE TABLE parking_spaces (
    space_id INT AUTO_INCREMENT PRIMARY KEY,
    parking_id INT NOT NULL,
    space_number VARCHAR(20) NOT NULL,
    is_occupied BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_spaces_parking FOREIGN KEY (parking_id) REFERENCES parkings(parking_id) ON DELETE CASCADE
);

CREATE TABLE companies (
    company_id INT AUTO_INCREMENT PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    discount_percentage DECIMAL(5,2) DEFAULT 0.00
);

CREATE TABLE clients (
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(100)
);

CREATE TABLE loyalty_cards (
    card_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    balance DECIMAL(10,2) DEFAULT 0.00,
    issue_date DATE NOT NULL,
    CONSTRAINT fk_cards_client FOREIGN KEY (client_id) REFERENCES clients(client_id) ON DELETE CASCADE
);

CREATE TABLE cars (
    car_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    license_plate VARCHAR(20) NOT NULL UNIQUE,
    car_model VARCHAR(50),
    CONSTRAINT fk_cars_client FOREIGN KEY (client_id) REFERENCES clients(client_id) ON DELETE CASCADE
);

CREATE TABLE parking_sessions (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    space_id INT NOT NULL,
    car_id INT NOT NULL,
    entry_time DATETIME NOT NULL,
    exit_time DATETIME,
    fee DECIMAL(10,2),
    CONSTRAINT fk_sessions_space FOREIGN KEY (space_id) REFERENCES parking_spaces(space_id) ON DELETE CASCADE,
    CONSTRAINT fk_sessions_car FOREIGN KEY (car_id) REFERENCES cars(car_id) ON DELETE CASCADE
);

CREATE TABLE reservations (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    space_id INT NOT NULL,
    client_id INT NOT NULL,
    start_time DATETIME NOT NULL,
    end_time DATETIME NOT NULL,
    status VARCHAR(30) DEFAULT 'Active',
    CONSTRAINT fk_reservations_space FOREIGN KEY (space_id) REFERENCES parking_spaces(space_id) ON DELETE CASCADE,
    CONSTRAINT fk_reservations_client FOREIGN KEY (client_id) REFERENCES clients(client_id) ON DELETE CASCADE
);

CREATE TABLE tickets (
    ticket_id INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT NOT NULL,
    fine_amount DECIMAL(10,2) NOT NULL,
    reason VARCHAR(255),
    is_paid BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_tickets_session FOREIGN KEY (session_id) REFERENCES parking_sessions(session_id) ON DELETE CASCADE
);

CREATE INDEX idx_sessions_entry_time ON parking_sessions(entry_time);
CREATE INDEX idx_reservations_start_time ON reservations(start_time);
CREATE INDEX idx_clients_phone ON clients(phone);
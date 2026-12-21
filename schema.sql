CREATE DATABASE IF NOT EXISTS car_membership;
USE car_membership;
CREATE TABLE members (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    car_model VARCHAR(50),
    license_plate VARCHAR(20) NOT NULL UNIQUE,
    membership_type VARCHAR(20),
    contact VARCHAR(50),
    account_number VARCHAR(50)
);

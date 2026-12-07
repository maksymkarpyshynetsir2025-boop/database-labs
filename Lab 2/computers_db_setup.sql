
CREATE DATABASE IF NOT EXISTS computers_db;
USE computers_db;


DROP TABLE IF EXISTS PC;
DROP TABLE IF EXISTS Laptop;
DROP TABLE IF EXISTS Printer;
DROP TABLE IF EXISTS Product;


CREATE TABLE Product (
    maker VARCHAR(10),
    model VARCHAR(50) PRIMARY KEY,
    type VARCHAR(50)
);


CREATE TABLE PC (
    code INT PRIMARY KEY,
    model VARCHAR(50),
    speed SMALLINT,
    ram SMALLINT,
    hd REAL,
    cd VARCHAR(10),
    price DECIMAL(10,2),
    FOREIGN KEY (model) REFERENCES Product(model)
);


CREATE TABLE Laptop (
    code INT PRIMARY KEY,
    model VARCHAR(50),
    speed SMALLINT,
    ram SMALLINT,
    hd REAL,
    screen TINYINT,
    price DECIMAL(10,2),
    FOREIGN KEY (model) REFERENCES Product(model)
);


CREATE TABLE Printer (
    code INT PRIMARY KEY,
    model VARCHAR(50),
    color VARCHAR(1),
    type VARCHAR(10),
    price DECIMAL(10,2),
    FOREIGN KEY (model) REFERENCES Product(model)
);

CREATE TABLE IF NOT EXISTS Income (
    code INT PRIMARY KEY,
    point INT,
    date DATE,
    inc DECIMAL(10,2)
);


CREATE TABLE IF NOT EXISTS Outcome (
    code INT PRIMARY KEY,
    point INT,
    date DATE,
    `out` DECIMAL(10,2)
);
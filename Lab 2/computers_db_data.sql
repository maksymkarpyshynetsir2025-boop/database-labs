USE computers_db;


INSERT INTO Product (maker, model, type) VALUES 
('B', '1121', 'PC'),
('A', '1232', 'PC'),
('A', '1233', 'PC'),
('E', '1260', 'PC'),
('A', '1298', 'Laptop'),
('A', '1321', 'Laptop'),
('A', '1401', 'Printer'),
('A', '1408', 'Printer'),
('D', '1433', 'Printer'),
('E', '1434', 'Printer');


INSERT INTO PC (code, model, speed, ram, hd, cd, price) VALUES 
(1, '1232', 500, 32, 5.0, '12x', 600.00),
(2, '1121', 750, 64, 8.0, '24x', 850.00),
(3, '1233', 500, 32, 5.0, '12x', 600.00),
(4, '1121', 600, 128, 14.0, '40x', 950.00),
(5, '1260', 800, 64, 10.0, '32x', 980.00);


INSERT INTO Laptop (code, model, speed, ram, hd, screen, price) VALUES 
(1, '1298', 450, 64, 10.0, 12, 1200.00),
(2, '1321', 500, 64, 8.0, 15, 1350.00);


INSERT INTO Printer (code, model, color, type, price) VALUES 
(1, '1401', 'n', 'Laser', 150.00),
(2, '1408', 'y', 'Jet', 270.00),
(3, '1433', 'y', 'Jet', 290.00),
(4, '1434', 'n', 'Laser', 170.00);



INSERT INTO Income (code, point, date, inc) VALUES 
(1, 1, '2026-03-10', 500.00),
(2, 2, '2026-03-15', 300.00)
ON DUPLICATE KEY UPDATE code=code;

INSERT INTO Outcome (code, point, date, `out`) VALUES 
(1, 1, '2026-03-12', 200.00),
(2, 2, '2026-03-20', 150.00)
ON DUPLICATE KEY UPDATE code=code;



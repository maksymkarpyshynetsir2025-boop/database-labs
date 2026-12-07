INSERT IGNORE INTO retail_chains (chain_id, chain_name, office_address) VALUES
(1, 'Ашан Україна', 'вул. Берковецька 6, Київ'),
(2, 'Сільпо', 'вул. Пасічна, 127, Львів'),
(3, 'АТБ-Маркет', 'просп. Свободи, 35, Дніпро'),
(4, 'Фора', 'вул. Машинобудівна, 12, Київ'),
(5, 'Метро', 'вул. Стрийська, 30, Львів');

INSERT IGNORE INTO parkings (parking_id, chain_id, address, total_spaces) VALUES
(1, 1, 'м. Львів, вул. Володимира Великого, 58', 50),
(2, 2, 'м. Львів, вул. Кульпарківська, 226А', 80),
(3, 3, 'м. Львів, пр. Чорновола, 67', 30),
(4, 4, 'м. Львів, вул. Антоновича, 110', 40),
(5, 5, 'м. Львів, вул. Стрийська, 30', 100);

INSERT IGNORE INTO parking_spaces (space_id, parking_id, space_number, is_occupied) VALUES
(1, 1, ‚A-01‘, 0), (2, 1, ‚A-02‘, 1), (3, 1, ‚A-03‘, 0),
(4, 2, ‚B-01‘, 1), (5, 2, ‚B-02‘, 0), (6, 3, ‚C-01‘, 0),
(7, 4, ‚D-01‘, 0), (8, 5, ‚E-01‘, 0);

INSERT IGNORE INTO companies (company_id, company_name, discount_percentage) VALUES
(1, 'SoftServe', 15.00),
(2, 'GlobalLogic', 10.00),
(3, 'EPAM Systems', 20.00),
(4, 'Intellias', 12.00),
(5, 'Luxoft', 10.00);

INSERT IGNORE INTO clients (client_id, full_name, phone, email) VALUES
(1, 'Петренко Олександр Іванович', '+380501112233', 'petrenko@gmail.com'),
(2, 'Ковальчук Марія Олегівна', '+380672223344', 'kovalchuk@ukr.net'),
(3, 'Шевченко Андрій Васильович'  ' ‚+380933334455', 'shevchenko@gmail.com'),
(4, 'Мельник Ірина Петрівна', '+380634445566', 'melnyk@gmail.com'),
(5, 'Бондаренко Тарас Миколайович', '+380995556677', NULL);

INSERT IGNORE INTO loyalty_cards (card_id, client_id, balance, issue_date) VALUES
(1, 1, 250.00, ‚2025-01-15‘),
(2, 2, 500.50, ‚2025-03-20‘),
(3, 3, 120.00, ‚2025-06-10‘),
(4, 4, 300.00, ‚2025-08-05‘),
(5, 5, 75.25, ‚2025-09-12‘);

INSERT IGNORE INTO cars (car_id, client_id, license_plate, car_model) VALUES
(1, 1, 'BC7777AA', 'Toyota Camry'),
(2, 2, 'AA1234BB', 'Volkswagen Golf'),
(3, 3, 'BC9999OK', 'Skoda Octavia'),
(4, 4, 'AA5555KK', 'Honda Civic'),
(5, 5, 'BC1010HM', 'Renault Duster');

INSERT IGNORE INTO parking_sessions (session_id, space_id, car_id, entry_time, exit_time, fee) VALUES
(1, 2, 1, '2026-10-01 10:00:00', '2026-10-01 12:30:00', 75.00),
(2, 4, 2, '2026-10-01 11:15:00', NULL, NULL),
(3, 1, 4, '2026-10-02 08:30:00', '026-10-02 10:00:00', 45.00),
(4, 5, 5, '2026-10-03 13:00:00', '2026-10-03 18:20:00', 160.00),
(5, 6, 3, '2026-10-04 09:40:00', NULL, NULL);

UPDATE parking_spaces SET is_occupied = 0 WHERE space_id = 2;
UPDATE parking_spaces SET is_occupied = 1 WHERE space_id = 6;

INSERT IGNORE INTO reservations (reservation_id, space_id, client_id, start_time, end_time, status) VALUES
(1, 1, 3, '2026-10-02 09:00:00', '2026-10-02 14:00:00', ‚Active‘),
(2, 5, 5, '2026-10-03 12:30:00', '2026-10-03 19:00:00', ‚Completed‘),
(3, 3, 1, '2026-10-05 10:00:00', '2026-10-05 12:00:00', ‚Active‘),
(4, 7, 4, '2026-10-06 15:00:00', '2026-10-06 17:00:00', ‚Cancelled‘),
(5, 8, 2, '2026-10-07 08:00:00', '2026-10-07 20:00:00', ‚Active‘);

INSERT IGNORE INTO tickets (ticket_id, session_id, fine_amount, reason, is_paid) VALUES
(1, 1, 200.00, 'Перевищення часу паркування', 0),
(2, 2, 150.00, 'Паркування поза розміткою', 1),
(3, 3, 100.00, 'Відсутність оплати', 0),
(4, 4, 200.00, 'Перевищення часу паркування', 1),
(5, 5, 300.00, 'Займання двох паркомісць', 0);
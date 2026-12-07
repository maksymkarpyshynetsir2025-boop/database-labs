USE parking_db;

CREATE TABLE IF NOT EXISTS payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER trg_payments_bi_check_client
BEFORE INSERT ON payments
FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT 1 FROM clients WHERE client_id = NEW.client_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Помилка цілісності: клієнта з таким client_id не існує';
    END IF;
END//

CREATE TRIGGER trg_payments_bu_check_client
BEFORE UPDATE ON payments
FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT 1 FROM clients WHERE client_id = NEW.client_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Помилка цілісності: новий client_id не існує в таблиці clients';
    END IF;
END//

DELIMITER ;


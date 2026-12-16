USE parking_db;

DELIMITER $$

DROP TRIGGER IF EXISTS trg_clients_before_insert_phone_check $$

CREATE TRIGGER trg_clients_before_insert_phone_check
BEFORE INSERT ON clients
FOR EACH ROW
BEGIN
    SET NEW.phone = TRIM(NEW.phone);

    IF NEW.phone IS NULL OR NEW.phone = '' OR CHAR_LENGTH(NEW.phone) < 7 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid phone number: must be at least 7 characters long';
    END IF;
END $$

DELIMITER ;
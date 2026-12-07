USE parking_db;

CREATE TABLE IF NOT EXISTS client_notes (
    note_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    note_text VARCHAR(255) NOT NULL
);

DELIMITER //

CREATE TRIGGER trg_client_notes_before_insert
BEFORE INSERT ON client_notes
FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT 1 FROM clients WHERE client_id = NEW.client_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Client with given client_id does not exist';
    END IF;
END//

CREATE TRIGGER trg_client_notes_before_update
BEFORE UPDATE ON client_notes
FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT 1 FROM clients WHERE client_id = NEW.client_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Target client_id does not exist';
    END IF;
END//
DELIMITER ;

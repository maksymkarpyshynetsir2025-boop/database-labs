USE parking_db;

CREATE TABLE IF NOT EXISTS audit_deleted_clients (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    full_name VARCHAR(150),
    phone VARCHAR(30),
    email VARCHAR(150),
    deleted_at DATETIME NOT NULL
);

DELIMITER $$

DROP TRIGGER IF EXISTS trg_clients_after_delete $$

CREATE TRIGGER trg_clients_after_delete
AFTER DELETE ON clients
FOR EACH ROW
BEGIN
    INSERT INTO audit_deleted_clients (client_id, full_name, phone, email, deleted_at)
    VALUES (OLD.client_id, OLD.full_name, OLD.phone, OLD.email, NOW());
END $$

DELIMITER ;
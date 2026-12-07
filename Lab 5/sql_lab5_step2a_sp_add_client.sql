USE parking_db;

DELIMITER //

CREATE PROCEDURE sp_add_client(
    IN p_full_name VARCHAR(150),
    IN p_phone VARCHAR(30)
)
BEGIN
    INSERT INTO clients (full_name, phone)
    VALUES (p_full_name, p_phone);

    SELECT * FROM clients WHERE client_id = LAST_INSERT_ID();
END//

DELIMITER ;

CALL sp_add_client('Тестовий Клієнт', '+380670001122');
DELIMITER //

CREATE PROCEDURE sp_insert_noname_clients()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE v_phone VARCHAR(30);

    WHILE i <= 10 DO
        SET v_phone = CONCAT('+38000', LPAD(FLOOR(RAND() * 10000000), 7, '0'));

        WHILE EXISTS (SELECT 1 FROM clients WHERE phone = v_phone) DO
            SET v_phone = CONCAT('+38000', LPAD(FLOOR(RAND() * 10000000), 7, '0'));
        END WHILE;

        INSERT INTO clients (full_name, phone)
        VALUES (CONCAT('Noname', i), v_phone);

        SET i = i + 1;
    END WHILE;

    SELECT client_id, full_name, phone
    FROM clients
    WHERE full_name REGEXP '^Noname([1-9]|10)$'
    ORDER BY client_id DESC
    LIMIT 10;
END//

DELIMITER ;
USE parking_db;

DELIMITER //

CREATE PROCEDURE sp_add_reservation_by_values(
    IN p_phone VARCHAR(30),
    IN p_space_number VARCHAR(30)
)
BEGIN
    DECLARE v_client_id INT;
    DECLARE v_space_id INT;

    SELECT client_id INTO v_client_id
    FROM clients
    WHERE phone = p_phone
    LIMIT 1;

    SELECT space_id INTO v_space_id
    FROM parking_spaces
    WHERE space_number = p_space_number
    LIMIT 1;

    IF v_client_id IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Client with given phone not found';
    END IF;

    IF v_space_id IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Parking space with given space_number not found';
    END IF;

    INSERT INTO reservations (client_id, space_id)
    VALUES (v_client_id, v_space_id);

    SELECT r.reservation_id,
           c.client_id,
           c.full_name,
           c.phone,
           s.space_id,
           s.space_number
    FROM reservations r
    JOIN clients c ON r.client_id = c.client_id
    JOIN parking_spaces s ON r.space_id = s.space_id
    WHERE r.reservation_id = LAST_INSERT_ID();
END//

DELIMITER ;
USE parking_db;

DELIMITER $$

DROP FUNCTION IF EXISTS fn_max_space_id $$

CREATE FUNCTION fn_max_space_id()
RETURNS INT
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_max_id INT DEFAULT 0;

    SELECT COALESCE(MAX(space_id), 0)
    INTO v_max_id
    FROM parking_spaces;

    RETURN v_max_id;
END $$

DELIMITER ;
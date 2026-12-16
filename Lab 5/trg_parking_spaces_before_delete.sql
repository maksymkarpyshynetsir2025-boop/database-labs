USE parking_db;

DELIMITER $$

DROP TRIGGER IF EXISTS trg_parking_spaces_before_delete $$

CREATE TRIGGER trg_parking_spaces_before_delete
BEFORE DELETE ON parking_spaces
FOR EACH ROW
BEGIN
    IF OLD.is_occupied = 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot delete an occupied parking space';
    END IF;
END $$

DELIMITER ;
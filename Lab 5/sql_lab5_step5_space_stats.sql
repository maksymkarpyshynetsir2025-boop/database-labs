USE parking_db;

DROP PROCEDURE IF EXISTS sp_get_space_stats;

DELIMITER $$

CREATE PROCEDURE sp_get_space_stats()
BEGIN
    SELECT fn_max_space_id() AS max_space_id,
           COUNT(*) AS total_spaces
    FROM parking_spaces;
END $$

DELIMITER ;

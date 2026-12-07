
USE parking_db;

DELIMITER //

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_split_spaces_by_cursor`()
BEGIN
    DECLARE v_done INT DEFAULT FALSE;
    DECLARE v_space_id INT;
    DECLARE v_parking_id INT;
    DECLARE v_space_number VARCHAR(30);
    DECLARE v_is_occupied TINYINT;
    DECLARE v_ts VARCHAR(32);
    DECLARE v_t1 VARCHAR(128);
    DECLARE v_t2 VARCHAR(128);

    DECLARE cur_spaces CURSOR FOR
        SELECT space_id, parking_id, space_number, is_occupied
        FROM parking_spaces;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = TRUE;

    SET v_ts = DATE_FORMAT(NOW(6), '%Y%m%d_%H%i%s_%f');
    SET v_t1 = CONCAT('spaces_part_a_', v_ts);
    SET v_t2 = CONCAT('spaces_part_b_', v_ts);

    SET @sql_create_1 = CONCAT('CREATE TABLE `', v_t1, '` LIKE parking_spaces');
    PREPARE stmt1 FROM @sql_create_1;
    EXECUTE stmt1;
    DEALLOCATE PREPARE stmt1;

    SET @sql_create_2 = CONCAT('CREATE TABLE `', v_t2, '` LIKE parking_spaces');
    PREPARE stmt2 FROM @sql_create_2;
    EXECUTE stmt2;
    DEALLOCATE PREPARE stmt2;

    OPEN cur_spaces;

    read_loop: LOOP
        FETCH cur_spaces INTO v_space_id, v_parking_id, v_space_number, v_is_occupied;

        IF v_done THEN
            LEAVE read_loop;
        END IF;

        IF RAND() < 0.5 THEN
            SET @sql_ins = CONCAT(
                'INSERT INTO `', v_t1, '` (space_id, parking_id, space_number, is_occupied) VALUES (',
                v_space_id, ', ', v_parking_id, ', ''', v_space_number, ''', ', v_is_occupied, ')'
            );
        ELSE
            SET @sql_ins = CONCAT(
                'INSERT INTO `', v_t2, '` (space_id, parking_id, space_number, is_occupied) VALUES (',
                v_space_id, ', ', v_parking_id, ', ''', v_space_number, ''', ', v_is_occupied, ')'
            );
        END IF;

        PREPARE stmt_ins FROM @sql_ins;
        EXECUTE stmt_ins;
        DEALLOCATE PREPARE stmt_ins;
    END LOOP;

    CLOSE cur_spaces;

    SELECT v_t1 AS table_1, v_t2 AS table_2;
END//

DELIMITER ;

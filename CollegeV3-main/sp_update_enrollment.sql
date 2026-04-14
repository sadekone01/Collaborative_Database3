DELIMITER //

CREATE OR REPLACE PROCEDURE sp_update_student_enrollment(
    IN p_first_name VARCHAR(255),
    IN p_last_name VARCHAR(255),
    IN p_student_id INT,
    IN p_course_id INT,
    IN p_semester_id INT,
    IN p_room_id INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '40000' SET MESSAGE_TEXT = 'Transaction failed, rolled back';
    END;

    -- Start transaction
    START TRANSACTION;

    -- Lock the student row to prevent concurrent updates
    SELECT * FROM student
    WHERE id = p_student_id
    FOR UPDATE;

    -- Check if student exists
    IF NOT EXISTS (SELECT 1 FROM student WHERE id = p_student_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Student does not exist';
    END IF;

    -- Update enrollment for the specific course
    UPDATE enrollment
    SET 
        student_id   = p_student_id,
        course_id    = p_course_id,
        semester_id  = p_semester_id,
        room_id      = p_room_id
    WHERE student_id = p_student_id
      AND course_id  = p_course_id;

    COMMIT;
END //

DELIMITER ;

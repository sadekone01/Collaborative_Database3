DELIMITER //

CREATE PROCEDURE enroll_student (
    IN p_student_id INT,
    IN p_course_id INT
)
BEGIN
    -- Start a transaction
    START TRANSACTION;
    
    -- Lock the student record to avoid duplicate enrollments during concurrent inserts
    SELECT * FROM enrollment
    WHERE student_id = p_student_id AND course_id = p_course_id
    FOR UPDATE;

    -- Check if student is already enrolled (data validation)
    IF NOT EXISTS (
        SELECT 1 FROM enrollment
        WHERE student_id = p_student_id AND course_id = p_course_id
    ) THEN
        INSERT INTO enrollment (student_id, course_id, date_enrolled)
        VALUES (p_student_id, p_course_id, CURDATE());
    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Student is already enrolled in this course';
    END IF;

    -- Commit the transaction
    COMMIT;
END //

DELIMITER ;

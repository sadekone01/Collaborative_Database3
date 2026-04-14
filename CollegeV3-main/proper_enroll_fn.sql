DROP FUNCTION IF EXISTS fn_can_enroll;

DELIMITER //

CREATE FUNCTION fn_can_enroll(
    p_student_id INT,
    p_course_id INT
)
RETURNS BOOLEAN
DETERMINISTIC
BEGIN
    DECLARE can_enroll BOOLEAN DEFAULT TRUE;

    -- Check if course exists and is open
    IF NOT EXISTS (
        SELECT 1 
        FROM course 
        WHERE course_id = p_course_id
          AND status = 'open'
    ) THEN
        SET can_enroll = FALSE;
    END IF;

    -- Check if student has a hold
    IF EXISTS (
        SELECT 1 
        FROM student 
        WHERE student_id = p_student_id
          AND hold = 1
    ) THEN
        SET can_enroll = FALSE;
    END IF;

    RETURN can_enroll;
END //

DELIMITER ;

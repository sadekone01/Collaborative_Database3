DELIMITER $$

CREATE FUNCTION f_course_fill_pct(
    p_course_schedule_id INT
)
RETURNS DECIMAL(5,2)
DETERMINISTIC
BEGIN
    DECLARE v_fill DECIMAL(5,2);
    DECLARE v_enrolled INT;
    DECLARE v_capacity INT;

    SELECT COUNT(DISTINCT student_id)
    INTO v_enrolled
    FROM student_schedule
    WHERE course_schedule_id = p_course_schedule_id;

    SELECT r.max_capacity
    INTO v_capacity
    FROM room_schedule rs
    JOIN room r ON r.id = rs.room_id
    WHERE rs.course_schedule_id = p_course_schedule_id
    LIMIT 1;

    IF v_capacity IS NULL OR v_capacity = 0 THEN
        SET v_fill = NULL;
    ELSE
        SET v_fill = ROUND(100 * v_enrolled / v_capacity, 2);
    END IF;

    RETURN v_fill;
END$$

DELIMITER ;

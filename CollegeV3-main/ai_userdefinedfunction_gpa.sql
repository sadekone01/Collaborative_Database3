DELIMITER //

CREATE FUNCTION CalculateGPA(p_student_id INT)
RETURNS DECIMAL(4,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE total_points DECIMAL(10,2) DEFAULT 0;
    DECLARE total_credits INT DEFAULT 0;
    DECLARE gpa DECIMAL(4,2);

    -- Calculate total weighted points
    SELECT 
        SUM(
            CASE grade
                WHEN 'A' THEN 4.0
                WHEN 'A-' THEN 3.7
                WHEN 'B+' THEN 3.3
                WHEN 'B' THEN 3.0
                WHEN 'B-' THEN 2.7
                WHEN 'C+' THEN 2.3
                WHEN 'C' THEN 2.0
                WHEN 'C-' THEN 1.7
                WHEN 'D' THEN 1.0
                WHEN 'F' THEN 0.0
                ELSE 0.0
            END * c.credit
        ),
        SUM(c.credit)
    INTO total_points, total_credits
    FROM enrollment e
    JOIN course c ON e.course_id = c.course_id
    WHERE e.student_id = p_student_id;

    IF total_credits = 0 THEN
        SET gpa = 0.00;
    ELSE
        SET gpa = total_points / total_credits;
    END IF;

    RETURN ROUND(gpa, 2);
END //

DELIMITER ;


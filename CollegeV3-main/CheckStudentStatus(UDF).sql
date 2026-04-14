 DELIMITER //

CREATE FUNCTION IsValidStudent(p_student_id INT)
RETURNS BOOLEAN
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE student_count INT;
    
    SELECT COUNT(*) INTO student_count
    FROM student 
    WHERE student_id = p_student_id;
    
    RETURN student_count > 0;
END //
DELIMITER //

CREATE PROCEDURE AssignGrade(
    IN p_enrollment_id INT,
    IN p_letter_grade VARCHAR(45),
    IN p_audit_userid INT
)
BEGIN
    DECLARE existing_grade_id INT;
    DECLARE enrollment_exists INT DEFAULT 0;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    
    START TRANSACTION;
    
    -- Lock the enrollment record 
    SELECT COUNT(*) INTO enrollment_exists 
    FROM enrollment 
    WHERE enrollment_id = p_enrollment_id
    FOR UPDATE;
    
    IF enrollment_exists = 0 THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Enrollment record not found';
    END IF;
    
    -- Lock the grade record if it exists
    SELECT grade_id INTO existing_grade_id 
    FROM grade 
    WHERE enrollment_id = p_enrollment_id
    FOR UPDATE;
    
    IF existing_grade_id IS NOT NULL THEN
        -- Update existing grade
        UPDATE grade 
        SET letter_grade = p_letter_grade,
            audit_timestamp = CURRENT_TIMESTAMP,
            audit_userid = p_audit_userid
        WHERE grade_id = existing_grade_id;
    ELSE
        -- Insert new grade
        INSERT INTO grade (letter_grade, enrollment_id, audit_userid)
        VALUES (p_letter_grade, p_enrollment_id, p_audit_userid);
    END IF;
    
    COMMIT;
END //
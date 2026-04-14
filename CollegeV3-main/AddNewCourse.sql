DELIMITER //

CREATE PROCEDURE AddNewCourse(
    IN p_course_name VARCHAR(45),
    IN p_credit INT,
    IN p_description LONGTEXT,
    IN p_semester_id INT,
    IN p_user_id INT,
    IN p_department_id INT,
    IN p_room_id INT,
    IN p_course_schedule_id INT,
    IN p_audit_userid INT
)
BEGIN
    DECLARE room_capacity INT;
    DECLARE current_count INT;
    DECLARE course_exists INT DEFAULT 0;
    DECLARE room_exists INT DEFAULT 0;
    DECLARE semester_exists INT DEFAULT 0;
    DECLARE department_exists INT DEFAULT 0;
    DECLARE instructor_exists INT DEFAULT 0;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    
    START TRANSACTION;
    
    -- Validate all foreign key constraints with locking
    SELECT COUNT(*) INTO room_exists FROM room WHERE room_id = p_room_id FOR UPDATE;
    SELECT COUNT(*) INTO semester_exists FROM semester WHERE semester_id = p_semester_id FOR UPDATE;
    SELECT COUNT(*) INTO department_exists FROM department WHERE department_id = p_department_id FOR UPDATE;
    SELECT COUNT(*) INTO instructor_exists FROM user WHERE user_id = p_user_id AND role_id = 2 FOR UPDATE; -- Role 2 = Instructor
    
    -- Check for duplicates
    SELECT COUNT(*) INTO course_exists 
    FROM course 
    WHERE course_name = p_course_name AND semester_id = p_semester_id
    FOR UPDATE;
    
    --  validations
    IF course_exists > 0 THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Course with this name already exists for the selected semester';
    END IF;
    
    IF room_exists = 0 THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Room does not exist';
    END IF;
    
    IF semester_exists = 0 THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Semester does not exist';
    END IF;
    
    IF department_exists = 0 THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Department does not exist';
    END IF;
    
    IF instructor_exists = 0 THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'User is not a valid instructor';
    END IF;
    
    -- Check room capacity
    SELECT capacity, current_enrollment INTO room_capacity, current_count
    FROM room WHERE room_id = p_room_id;
    
    IF current_count >= room_capacity THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Room is at full capacity';
    END IF;
    
    -- Insert new course
    INSERT INTO course (course_name, credit, description, semester_id, user_id, 
                       department_id, room_id, course_schedule_id, audit_userid)
    VALUES (p_course_name, p_credit, p_description, p_semester_id, p_user_id,
            p_department_id, p_room_id, p_course_schedule_id, p_audit_userid);
    
    COMMIT;
END //
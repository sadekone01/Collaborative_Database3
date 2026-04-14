DELIMITER //

CREATE PROCEDURE AddCourse (
    IN p_course_name VARCHAR(100),
    IN p_credit INT,
    IN p_description TEXT,
    IN p_semester_id INT,
    IN p_user_id INT,
    IN p_department_id INT,
    IN p_room_id INT,
    IN p_course_schedule_id INT,
    IN p_audit_userid INT
)
BEGIN
    DECLARE v_exists INT DEFAULT 0;
    DECLARE v_conflict INT DEFAULT 0;
    DECLARE v_valid_semester INT DEFAULT 0;
    DECLARE v_valid_room INT DEFAULT 0;
    DECLARE v_valid_schedule INT DEFAULT 0;
    DECLARE v_valid_user INT DEFAULT 0;
    DECLARE v_valid_department INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Transaction rolled back due to error.';
    END;

    START TRANSACTION;

    -- ✅ Basic Value Validation
    IF p_course_name IS NULL OR TRIM(p_course_name) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Course name cannot be empty.';
    END IF;

    IF p_credit <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Credit value must be positive.';
    END IF;

    -- ✅ Check that foreign key references exist
    SELECT COUNT(*) INTO v_valid_semester FROM semester WHERE semester_id = p_semester_id;
    SELECT COUNT(*) INTO v_valid_room FROM room WHERE room_id = p_room_id;
    SELECT COUNT(*) INTO v_valid_schedule FROM course_schedule WHERE course_schedule_id = p_course_schedule_id;
    SELECT COUNT(*) INTO v_valid_user FROM user WHERE user_id = p_user_id;
    SELECT COUNT(*) INTO v_valid_department FROM department WHERE department_id = p_department_id;

    IF v_valid_semester = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid semester ID.';
    END IF;
    IF v_valid_room = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid room ID.';
    END IF;
    IF v_valid_schedule = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid course schedule ID.';
    END IF;
    IF v_valid_user = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid user (instructor) ID.';
    END IF;
    IF v_valid_department = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid department ID.';
    END IF;

    -- ✅ Check if course already exists (same name and semester)
    SELECT COUNT(*) INTO v_exists
    FROM course
    WHERE LOWER(course_name) = LOWER(p_course_name)
      AND semester_id = p_semester_id;

    IF v_exists > 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Course already exists for this semester.';
    END IF;

    -- ✅ Check for scheduling conflict (same room + same schedule)
    SELECT COUNT(*) INTO v_conflict
    FROM course
    WHERE room_id = p_room_id
      AND course_schedule_id = p_course_schedule_id
      AND semester_id = p_semester_id;

    IF v_conflict > 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Schedule conflict: another class already uses this room and time.';
    END IF;

    -- ✅ If all validations pass, insert the new course
    INSERT INTO course (
        course_name, credit, description, semester_id,
        user_id, department_id, room_id, course_schedule_id,
        audit_userid, audit_timestamp
    )
    VALUES (
        p_course_name, p_credit, p_description, p_semester_id,
        p_user_id, p_department_id, p_room_id, p_course_schedule_id,
        p_audit_userid, NOW()
    );

    COMMIT;
END //

DELIMITER ;

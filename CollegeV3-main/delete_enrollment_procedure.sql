DROP PROCEDURE IF EXISTS delete_enrollment;

DELIMITER //

CREATE PROCEDURE delete_enrollment (
    IN p_student_id INT,
    IN p_course_id INT
)
BEGIN
	-- Start a new transaction
	START TRANSACTION;

	-- Lock the record before deleting
	SELECT * FROM enrollment
	WHERE student_id = p_student_id AND course_id = p_course_id
	FOR UPDATE;

	-- the IF statement to check if the enrollment actually exists before deleting it 
	IF EXISTS (
		SELECT 1 FROM enrollment -- the 1 checks if a row exists, it does not mean select the number 1
		WHERE student_id = p_student_id AND  course_id = p_course_id
	) THEN

		-- IF the enrollment exists we can delete it
		DELETE FROM enrollment
		WHERE student_id = p_student_id AND course_id = p_course_id;

	ELSE
		-- IF it does not exist create an error
		SIGNAL SQLSTATE '45000' 
		SET MESSAGE_TEXT = 'Error: No enrollment found for this student and course. Please verify the student and course IDs before attempting deletion.';
	END IF;

	-- Commit the transaction
	COMMIT;

END //

DELIMITER ;

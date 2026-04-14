-- View 1: Courses with their instructors and department
CREATE OR REPLACE VIEW course_instructor_department AS
SELECT 
    c.course_id,
    c.course_name,
    CONCAT(u.first_name, ' ', u.last_name) AS instructor_name,
    d.department_name,
    c.credit
FROM course c
JOIN user u ON c.user_id = u.user_id
JOIN department d ON c.department_id = d.department_id;

-- View 2: Room occupancy summary
CREATE OR REPLACE VIEW room_occupancy AS
SELECT
    r.room_id,
    r.building,
    r.room_num,
    r.capacity,
    COUNT(e.enrollment_id) AS enrolled_students,
    r.capacity - COUNT(e.enrollment_id) AS available_seats
FROM room r
LEFT JOIN course c ON r.room_id = c.room_id
LEFT JOIN enrollment e ON c.course_id = e.course_id
GROUP BY r.room_id;

-- View 3: Instructor course load
CREATE OR REPLACE VIEW instructor_course_load AS
SELECT
    u.user_id,
    CONCAT(u.first_name, ' ', u.last_name) AS instructor_name,
    COUNT(c.course_id) AS total_courses
FROM user u
JOIN course c ON u.user_id = c.user_id
WHERE u.role_id = 2
GROUP BY u.user_id;

-- View 4: Student enrollment count per semester
CREATE OR REPLACE VIEW student_enrollment_per_semester AS
SELECT
    s.student_id,
    CONCAT(u.first_name, ' ', u.last_name) AS student_name,
    sem.semester_id,
    sem.year,
    t.term_name,
    COUNT(e.enrollment_id) AS courses_enrolled
FROM student s
JOIN user u ON s.user_id = u.user_id
JOIN enrollment e ON s.student_id = e.student_id
JOIN course c ON e.course_id = c.course_id
JOIN semester sem ON c.semester_id = sem.semester_id
JOIN term t ON sem.term_id = t.term_id
GROUP BY s.student_id, sem.semester_id;
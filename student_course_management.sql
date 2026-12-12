SHOW DATABASES;
USE institute_db;
SELECT DATABASE();
SHOW TABLES;
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Enrollments;
SELECT COUNT(*) FROM Students;
SELECT COUNT(*) FROM Courses;
SELECT COUNT(*) FROM Enrollments;

UPDATE Students
SET city = 'Kozhikode'
WHERE student_id = 1;

DELETE FROM Enrollments
WHERE enrollment_id = 7;

SELECT *
FROM Students
WHERE city = 'Kochi';

SELECT *
FROM Enrollments
WHERE marks > 75;

SELECT *
FROM Courses
WHERE fee > 20000;

SELECT
    c.course_name,
    AVG(e.marks) AS average_marks
FROM Courses c
INNER JOIN Enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

SELECT
    c.course_name,
    COUNT(e.student_id) AS total_students
FROM Courses c
LEFT JOIN Enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

SELECT
    c.course_name,
    MAX(e.marks) AS highest_marks
FROM Courses c
LEFT JOIN Enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

SELECT
    s.name,
    e.marks
FROM Students s
INNER JOIN Enrollments e
ON s.student_id = e.student_id
WHERE e.marks > (
    SELECT AVG(marks)
    FROM Enrollments
);

SELECT
    c.course_name,
    AVG(e.marks) AS average_marks
FROM Courses c
INNER JOIN Enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING AVG(e.marks) = (
    SELECT MAX(course_average)
    FROM (
        SELECT AVG(marks) AS course_average
        FROM Enrollments
        GROUP BY course_id
    ) AS averages
);

SELECT
    s.name AS student_name,
    c.course_name,
    e.marks
FROM Students s
INNER JOIN Enrollments e
ON s.student_id = e.student_id
INNER JOIN Courses c
ON e.course_id = c.course_id;

SELECT
    s.name AS student_name,
    c.course_name,
    e.marks
FROM Students s
LEFT JOIN Enrollments e
ON s.student_id = e.student_id
LEFT JOIN Courses c
ON e.course_id = c.course_id;

SELECT * FROM Students;




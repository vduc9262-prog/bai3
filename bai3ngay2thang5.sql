CREATE DATABASE BAI3;

USE BAI3;



SELECT t.teacher_name,
       COUNT(c.course_id) AS total_courses
FROM teachers t
LEFT JOIN courses c
ON t.teacher_id = c.teacher_id
GROUP BY t.teacher_id, t.teacher_name;


SELECT c.course_name,
       COUNT(e.student_id) * c.course_fee AS total_revenue
FROM courses c
LEFT JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name, c.course_fee;


SELECT s.student_name,
       e.semester,
       COUNT(e.course_id) AS total_courses
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name, e.semester
HAVING COUNT(e.course_id) >= 3;


SELECT c.course_name,
AVG(g.score) AS average_score
FROM courses c
JOIN grades g
ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name
HAVING AVG(g.score) < 5.0;
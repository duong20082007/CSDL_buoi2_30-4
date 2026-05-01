-- 1
SELECT c.course_name, i.instructor_name
FROM Course c
LEFT JOIN Instructor i ON c.instructor_id = i.instructor_id;

-- 2
SELECT * 
FROM Student 
WHERE YEAR(birthday) = 2005;

-- 3
SELECT s.full_name, s.student_id, r.final_score
FROM Student s
JOIN Result r ON s.student_id = r.student_id
JOIN Course c ON r.course_id = c.course_id
WHERE c.course_name = 'Lập trình Web'
ORDER BY r.final_score DESC;

-- 4
SELECT 
    s.full_name AS 'Tên Sinh Viên', 
    c.course_name AS 'Tên Khóa Học', 
    i.instructor_name AS 'Tên Giảng Viên'
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Course c ON e.course_id = c.course_id
LEFT JOIN Instructor i ON c.instructor_id = i.instructor_id;
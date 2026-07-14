CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    major VARCHAR(50)
);
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100),
    credit INT
);
CREATE TABLE enrollments (
    student_id INT REFERENCES students(student_id),
    course_id INT REFERENCES courses(course_id),
    score NUMERIC(5,2),
    PRIMARY KEY (student_id, course_id) 
);

--ALIAS:
--Liệt kê danh sách sinh viên cùng tên môn học và điểm
--dùng bí danh bảng ngắn (vd. s, c, e)
--và bí danh cột như Tên sinh viên, Môn học, Điểm
SELECT 
    s.full_name AS "Tên sinh viên",
    c.course_name AS "Môn học",
    e.score AS "Điểm"
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

--Aggregate Functions:
--Tính cho từng sinh viên:
--Điểm trung bình
--Điểm cao nhất
--Điểm thấp nhất
SELECT 
    s.student_id,
    s.full_name AS "Tên sinh viên",
    ROUND(AVG(e.score), 2) AS "Điểm trung bình",
    MAX(e.score) AS "Điểm cao nhất",
    MIN(e.score) AS "Điểm thấp nhất"
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name;

--GROUP BY / HAVING:
--Tìm ngành học (major) có điểm trung bình cao hơn 7.5
SELECT 
    s.major,
    ROUND(AVG(e.score), 2) AS "Điểm trung bình ngành"
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.major
HAVING AVG(e.score) > 7.5;

--JOIN:
--Liệt kê tất cả sinh viên, môn học, số tín chỉ và điểm (JOIN 3 bảng)

SELECT 
    s.full_name,
    c.course_name,
    c.credit,
    e.score
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id;

--Subquery:
--Tìm sinh viên có điểm trung bình cao hơn điểm trung bình toàn trường
--Gợi ý: dùng AVG(score) trong subquery
 SELECT 
    s.full_name,
    ROUND(AVG(e.score), 2) AS "Điểm trung bình cá nhân"
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.score) > (
    -- Subquery: Tính điểm trung bình của toàn bộ các bản ghi trong trường
    SELECT AVG(score) 
    FROM enrollments
);

CREATE TABLE ss4_gioi1.students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    major INT,
    gpa DECIMAL(3,2)
);

CREATE TABLE ss4_gioi1.scholarships (
    id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(id),
    name VARCHAR(50),
    amount DECIMAL(10,2),
    year INT
);

INSERT INTO ss4_gioi1.students (name, age, major, gpa)
VALUES
    ('An', 20, 'CNTT', 3.5),
    ('Bình', 21, 'Toán', 3.2),
    ('Cường', 22, 'Văn', 3.8),
    ('Dương', 20, 'Vật Lý', 3.0),
    ('Em', 21, 'CNTT', 2.9);

INSERT INTO ss4_gioi1.scholarships (student_id, name, amount, year)
VALUES
    (1, 'Học bổng xuất sắc', 1000, 2025),
    (3, 'Học bổng xuất sắc', 1200, 2025),
    (2, 'Học bổng khuyến khích', 500, 2025),
    (4, 'Học bổng khuyến khích', 400, 2025);

--1
INSERT INTO ss4_gioi1.scholarships (student_id, name, amount, year)
VALUES (5, 'Học bổng khuyến khích', 450, 2025);
--2
UPDATE ss4_gioi1.students
SET gpa = 4.0
WHERE name = 'Học bổng xuất sắc';
--3
DELETE FROM ss4_gioi1.scholarships
WHERE student_id IN (
    SELECT id
    FROM ss4_gioi1.students
    WHERE gpa < 3.0
);
--4
SELECT
    s.name,
    s.major,
    sch.name,
    sch.amount
FROM ss4_gioi1.students s INNER JOIN ss4_gioi1.scholarships sch on s.id = sch.student_id
WHERE sch.year = 2025
ORDER BY sch.amount DESC;
--5
SELECT
    s.id,
    s.name,
    s.major,
    COUNT(sch.id) AS scholarship_count
FROM ss4_gioi1.students s
INNER JOIN ss4_gioi1.scholarships sch on s.id = sch.student_id
GROUP BY s.id, s.name, s.major
HAVING COUNT(sch.id) > 1
ORDER BY scholarship_count DESC, s.name;
--6
SELECT
    s.id,
    s.name,
    s.major
FROM ss4_gioi1.students s
INNER JOIN ss4_gioi1.scholarships s2 on s.id = s2.student_id
WHERE s2.name like '%C%' and s2.amount > 1000;
--7
SELECT id, name, major, gpa
FROM ss4_gioi1.students
ORDER BY gpa DESC
LIMIT 2
OFFSET 0;
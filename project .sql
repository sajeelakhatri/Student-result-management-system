-- =========================================
-- STUDENT RESULT MANAGEMENT SYSTEM
-- WITH CONSTRAINTS
-- =========================================

-- Clean Start
DROP DATABASE IF EXISTS student_result_db;
CREATE DATABASE student_result_db;
USE student_result_db;

-- =========================================
-- DDL: CREATE TABLES
-- =========================================

-- Students Table
CREATE TABLE Students (
    student_id INT AUTO_INCREMENT,
    
    name VARCHAR(50) NOT NULL,
    
    department VARCHAR(50) NOT NULL,
    
    PRIMARY KEY (student_id),

    -- Constraint: unique student name
    CONSTRAINT uq_student_name UNIQUE (name),

    -- Constraint: valid department names
    CONSTRAINT chk_department 
    CHECK (
        department IN (
            'Computer Science',
            'Software Engineering',
            'Information Technology'
        )
    )
);

-- Subjects Table
CREATE TABLE Subjects (
    subject_id INT AUTO_INCREMENT,
    
    subject_name VARCHAR(50) NOT NULL,
    
    PRIMARY KEY (subject_id),

    -- Constraint: subject names must be unique
    CONSTRAINT uq_subject_name UNIQUE (subject_name)
);

-- Marks Table (Bridge Table)
CREATE TABLE Marks (
    mark_id INT AUTO_INCREMENT,
    
    student_id INT NOT NULL,
    
    subject_id INT NOT NULL,
    
    marks_obtained INT NOT NULL,
    
    PRIMARY KEY (mark_id),

    -- Constraint: marks range 0 to 100
    CONSTRAINT chk_marks 
    CHECK (marks_obtained BETWEEN 0 AND 100),

    -- Constraint: one student can have one entry per subject
    CONSTRAINT uq_student_subject 
    UNIQUE (student_id, subject_id),

    -- Foreign Key Constraint
    CONSTRAINT fk_student 
    FOREIGN KEY (student_id)
    REFERENCES Students(student_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    -- Foreign Key Constraint
    CONSTRAINT fk_subject 
    FOREIGN KEY (subject_id)
    REFERENCES Subjects(subject_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

-- =========================================
-- DML: INSERT DATA
-- =========================================

INSERT INTO Students (name, department)
VALUES
('Ali', 'Computer Science'),
('Sara', 'Computer Science'),
('Ahmed', 'Software Engineering');

INSERT INTO Subjects (subject_name)
VALUES
('Math'),
('Physics'),
('Programming');

INSERT INTO Marks (student_id, subject_id, marks_obtained)
VALUES
(1, 1, 85),
(1, 2, 78),
(1, 3, 90),

(2, 1, 70),
(2, 2, 75),
(2, 3, 80),

(3, 1, 60),
(3, 2, 65),
(3, 3, 70);

-- =========================================
-- JOINS
-- =========================================

SELECT 
    s.name,
    sub.subject_name,
    m.marks_obtained
FROM Marks m
JOIN Students s 
ON m.student_id = s.student_id
JOIN Subjects sub 
ON m.subject_id = sub.subject_id;

-- =========================================
-- TOTAL MARKS
-- =========================================

SELECT 
    s.name,
    SUM(m.marks_obtained) AS total_marks
FROM Marks m
JOIN Students s 
ON m.student_id = s.student_id
GROUP BY s.name;

-- =========================================
-- PERCENTAGE
-- =========================================

SELECT 
    s.name,
    AVG(m.marks_obtained) AS percentage
FROM Marks m
JOIN Students s 
ON m.student_id = s.student_id
GROUP BY s.name;

-- =========================================
-- GRADE
-- =========================================

SELECT 
    s.name,
    AVG(m.marks_obtained) AS percentage,

    CASE
        WHEN AVG(m.marks_obtained) >= 80 THEN 'A'
        WHEN AVG(m.marks_obtained) >= 70 THEN 'B'
        WHEN AVG(m.marks_obtained) >= 60 THEN 'C'
        ELSE 'D'
    END AS grade

FROM Marks m
JOIN Students s 
ON m.student_id = s.student_id

GROUP BY s.name;

-- =========================================
-- UPDATE
-- =========================================

UPDATE Marks
SET marks_obtained = 88
WHERE student_id = 1
AND subject_id = 1;

-- =========================================
-- TCL (Transaction Control Language)
-- =========================================

START TRANSACTION;

INSERT INTO Students (name, department)
VALUES ('Hina', 'Computer Science');

ROLLBACK;
-- COMMIT;

-- =========================================
-- TOPPER
-- =========================================

SELECT 
    s.name,
    AVG(m.marks_obtained) AS percentage

FROM Marks m
JOIN Students s 
ON m.student_id = s.student_id

GROUP BY s.name

ORDER BY percentage DESC

LIMIT 1;
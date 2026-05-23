CREATE DATABASE IF NOT EXISTS QuanLyMonHoc;
USE QuanLyMonHoc;

DROP TABLE IF EXISTS Subject;
DROP TABLE IF EXISTS Student;

CREATE TABLE Student (
    StudentID VARCHAR(20) NOT NULL,
    FullName VARCHAR(100) NOT NULL,
    PRIMARY KEY (StudentID)
);
CREATE TABLE Subject (
    SubjectID VARCHAR(20) NOT NULL,
    SubjectName VARCHAR(100) NOT NULL,
    Credits INT NOT NULL,
    PRIMARY KEY (SubjectID),
    CONSTRAINT CHK_Credits CHECK (Credits > 0)
);

INSERT INTO Student (StudentID, FullName) VALUES 
('SV001', 'Nguyen Van A'),
('SV002', 'Tran Thi B');

INSERT INTO Subject (SubjectID, SubjectName, Credits) VALUES 
('CST101', 'Co so du lieu', 3),
('JAV202', 'Lap trinh Java', 4);

SELECT * FROM Student;
SELECT * FROM Subject;
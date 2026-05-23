CREATE DATABASE IF NOT EXISTS QuanLyDangKyMonHoc;
USE QuanLyDangKyMonHoc;

DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Subject;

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
CREATE TABLE Enrollment (
    StudentID VARCHAR(20) NOT NULL,
    SubjectID VARCHAR(20) NOT NULL,
    EnrollmentDate DATE NOT NULL,
    PRIMARY KEY (StudentID, SubjectID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (SubjectID) REFERENCES Subject(SubjectID)
);

INSERT INTO Student (StudentID, FullName) VALUES 
('SV001', 'Nguyen Van A'),
('SV002', 'Tran Thị B');

INSERT INTO Subject (SubjectID, SubjectName, Credits) VALUES 
('CST101', 'Co so du lieu', 3),
('JAV202', 'Lap trinh Java', 4);

INSERT INTO Enrollment (StudentID, SubjectID, EnrollmentDate) VALUES 
('SV001', 'CST101', '2026-05-20'),
('SV001', 'JAV202', '2026-05-21'),
('SV002', 'CST101', '2026-05-22');

SELECT 
    e.EnrollmentDate AS 'Ngay Dang Ky',
    s.StudentID AS 'Ma SV',
    s.FullName AS 'Ten Sinh Vien',
    sub.SubjectName AS 'Mon Hoc Dang Ky',
    sub.Credits AS 'So Tin Chi'
FROM Enrollment e
JOIN Student s ON e.StudentID = s.StudentID
JOIN Subject sub ON e.SubjectID = sub.SubjectID;
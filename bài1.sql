CREATE DATABASE IF NOT EXISTS QuanLySinhVien;
USE QuanLySinhVien;

DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Class;

CREATE TABLE Class (
    ClassID VARCHAR(20) NOT NULL,
    ClassName VARCHAR(100) NOT NULL,
    SchoolYear INT,
    PRIMARY KEY (ClassID)
);

CREATE TABLE Student (
    StudentID VARCHAR(20) NOT NULL,
    FullName VARCHAR(100) NOT NULL,
    BirthDate DATE,
    ClassID VARCHAR(20),
    PRIMARY KEY (StudentID),
    FOREIGN KEY (ClassID) REFERENCES Class(ClassID)
);

INSERT INTO Class (ClassID, ClassName, SchoolYear) VALUES 
('CNTT01', 'Cong nghe thong tin 1', 2026),
('ANM01', 'An toan thong tin 1', 2026);

INSERT INTO Student (StudentID, FullName, BirthDate, ClassID) VALUES 
('SV001', 'Nguyen Van A', '2005-05-15', 'CNTT01'),
('SV002', 'Tran Thi B', '2005-09-20', 'CNTT01'),
('SV003', 'Le Van C', '2005-02-11', 'ANM01');

SELECT * FROM Student;
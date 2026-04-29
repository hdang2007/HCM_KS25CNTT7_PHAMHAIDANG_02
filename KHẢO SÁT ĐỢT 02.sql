DROP DATABASE IF EXISTS online_learning;
CREATE DATABASE online_learning;
USE online_learning;

CREATE TABLE Student (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    BirthDate DATE,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Instructor (
    InstructorID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Course (
    CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    Description TEXT,
    TotalSessions INT CHECK (TotalSessions > 0),
    InstructorID INT,
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

CREATE TABLE Enrollment (
    EnrollmentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollDate DATE,
    UNIQUE(StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

CREATE TABLE Result (
    ResultID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    MidScore FLOAT CHECK (MidScore BETWEEN 0 AND 10),
    FinalScore FLOAT CHECK (FinalScore BETWEEN 0 AND 10),
    UNIQUE(StudentID, CourseID),
    FOREIGN KEY (StudentID, CourseID)
        REFERENCES Enrollment(StudentID, CourseID)
);

INSERT INTO Student (FullName, BirthDate, Email) VALUES
('Nguyen Van A', '2000-01-01', 'a@gmail.com'),
('Tran Thi B', '2001-02-02', 'b@gmail.com'),
('Le Van C', '2002-03-03', 'c@gmail.com'),
('Pham Thi D', '2000-04-04', 'd@gmail.com'),
('Hoang Van E', '1999-05-05', 'e@gmail.com');

INSERT INTO Instructor (FullName, Email) VALUES
('Teacher A', 't1@gmail.com'),
('Teacher B', 't2@gmail.com'),
('Teacher C', 't3@gmail.com'),
('Teacher D', 't4@gmail.com'),
('Teacher E', 't5@gmail.com');

INSERT INTO Course (CourseName, Description, TotalSessions, InstructorID) VALUES
('SQL Basic', 'Hoc SQL co ban', 10, 1),
('Java Core', 'Lap trinh Java', 15, 2),
('Web Dev', 'HTML CSS JS', 20, 3),
('Python', 'Python tu co ban den nang cao', 12, 4),
('Data Analysis', 'Phan tich du lieu', 18, 5);

INSERT INTO Enrollment (StudentID, CourseID, EnrollDate) VALUES
(1,1,'2024-01-01'),
(1,2,'2024-01-02'),
(2,1,'2024-01-03'),
(3,3,'2024-01-04'),
(4,4,'2024-01-05');

INSERT INTO Result (StudentID, CourseID, MidScore, FinalScore) VALUES
(1,1,8,9),
(1,2,7,8),
(2,1,6,7),
(3,3,9,9),
(4,4,5,6);

UPDATE Student
SET Email = 'newemail@gmail.com'
WHERE StudentID = 1;

UPDATE Course
SET Description = 'Khoa hoc SQL nang cao'
WHERE CourseID = 1;

UPDATE Result
SET FinalScore = 10
WHERE StudentID = 1 AND CourseID = 1;

DELETE FROM Result
WHERE StudentID = 4 AND CourseID = 4;

DELETE FROM Enrollment
WHERE StudentID = 4 AND CourseID = 4;

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;
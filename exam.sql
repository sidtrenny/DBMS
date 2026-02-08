DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;

CREATE TABLE Students(
    StudentID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    DOB DATE,
    Gender VARCHAR(100)
);

CREATE TABLE Courses(
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    CreditHours INT DEFAULT 3
);

CREATE TABLE Enrollments(
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Enrollments VALUES 
(1,1,2,'2026-11-20'),
(2,1,2,'2026-11-20'),
(3,2,2,'2026-11-20'),
(4,3,3,'2026-11-20'),
(5,4,2,'2026-11-20'),
(6,4,1,'2026-11-20');



INSERT INTO students VALUES
(1,'sidd','siddhartha.siddhi@gmail.com','2005-11-27','male'),
(2,'siddu','siddartha.siddhi@gmail.com','2005-11-27','male'),
(3,'siddii','siddhrtha.siddhi@gmail.com','2005-11-27','male'),
(4,'sidduuuu','sidduuuuhartha.siddhi@gmail.com','2005-11-27','male'),
(5,'aayusha','aayu@gmail.com','2006-03-01','female');


INSERT INTO Courses VALUES
(1,'BBA',130),
(2,'BCSIT',145),
(3,'BBM',128);

UPDATE students
SET Email = 'sidddddddd@gmail.com'
WHERE StudentID=3;

DELETE FROM Enrollments
WHERE StudentID = 1
AND CourseID=1;

SELECT 
Students.FullName,
Courses.CourseName,
Enrollments.EnrollDate
FROM Enrollments
INNER JOIN Students
ON Enrollments.StudentID = Students.StudentID
INNER JOIN Courses
ON ENrollments.CourseID = COurses.CourseID;

SELECT * FROM Students

SELECT Courses.CourseName
FROM Courses
LEFT JOIN Enrollments
    ON Courses.CourseID = Enrollments.CourseID
WHERE Enrollments.CourseID IS NULL;

SELECT 
    Courses.CourseName,
    COUNT(Enrollments.StudentID) AS TotalStudents
FROM Courses
LEFT JOIN Enrollments
    ON Courses.CourseID = Enrollments.CourseID
GROUP BY Courses.CourseName;

SELECT *
FROM Students
WHERE DOB > '2002-12-31';

SELECT *
FROM Students
WHERE FullName LIKE 'A%';

SELECT *
FROM Courses
WHERE CreditHours >= 3;


SELECT Students.StudentID, Students.FullName
FROM Students
INNER JOIN Enrollments
    ON Students.StudentID = Enrollments.StudentID
GROUP BY Students.StudentID, Students.FullName
HAVING COUNT(Enrollments.CourseID) > 1;


SELECT MAX(EnrollDate) AS LatestEnrollmentDate
FROM Enrollments;
SELECT MAX(EnrollDate) AS LatestEnrollmentDate
FROM Enrollments;








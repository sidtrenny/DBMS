Create Table Students(
StudentID int primary key,
FullName VARCHAR(100) not null,
Email VARCHAR(100) UNIQUE,
DOB date,
Gender VARCHAR(100)
);

Create Table Courses(
CourseID int primary key,
CourseName VARCHAR(100) not null,
CreditHours int default 3
);

Create Table Enrollments(
EnrollmentID int primary key,
StudentID int,
CourseID int,
foreign key(StudentID) REFERENCES Students(StudentID),
foreign key(CourseID) references Courses(CourseID),
EnrollDate date
);


INSERT INTO students VALUES
(1,'sidd','siddhartha.siddhi@gmail.com','2005-11-27','male'),
(2,'siddu','siddartha.siddhi@gmail.com','2005-11-27','male'),
(3,'siddii','siddhrtha.siddhi@gmail.com','2005-11-27','male'),
(4,'sidduuuu','sidduuuuhartha.siddhi@gmail.com','2005-11-27','male'),
(5,'aayusha','aayu@gmail.com','2006-03-01','female');

SELECT * FROM Students


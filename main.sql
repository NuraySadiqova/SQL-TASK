CREATE database UniversityDB

CREATE TABLE Faculties(
    FacultyID INT PRIMARY KEY IDENTITY(1,1),
    FacultyName VARCHAR(100) NOT NULL,
    DeanName VARCHAR (100)

)
CREATE TABLE Students (
    StudentID INT PRIMARY KEY IDENTITY (1,1),
    FirstName VARCHAR(50) NOT NULL ,
    LastName VARCHAR(50) NOT NULL ,
    FacultyID INT,
    FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID),
    EnrollmentYear INT

);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY IDENTITY (1,1),
    CourseName VARCHAR(100) NOT NULL ,
    Credits INT,
    FacultyID INT,
     FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID)
);

CREATE TABLE Grades (
    GradeID INT PRIMARY KEY IDENTITY (1,1),
    StudentID INT,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    CourseID INT,
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    Grade DECIMAL(4,2),
    Semester VARCHAR(20)
);

INSERT INTO Faculties (FacultyName )
VALUES
    ('Kompüter Elmleri'),
    ('Riyaziyyat'),
    ('Fizika'),
    ('Kimya')

INSERT INTO Students(FirstName,LastName,FacultyID)
VALUES
    ('Nuray' , 'Sadiqova' , 1),
    ('Asif' , 'Hajizade' , 2),
('Ilqar' , 'Mustafayev' , 3),
('Yaqut' , 'Resulbeyli' , null);

INSERT INTO Students(FirstName,LastName,FacultyID)
VALUES
    ('Nuray' , 'Sadiqova' , 1);
SELECT * FROM Students

INSERT INTO Courses (CourseName , Credits , FacultyID )
VALUES
    ('Riyaziyyat' , 5 , 1),
    ('Fizika' , 6 , 2),
    ('Biologiya' , 4 , 3),
    ('Komputer Elmleri' , 7 , 4),
    ('Ingilis Dili' , 5 , 3)

SELECT * FROM Faculties

INSERT INTO Grades(STUDENTID, COURSEID, GRADE, SEMESTER )
VALUES
    (1,3, 90,'YAZ'),
    (2, 4,65, 'YAZ'),
    (3, 2, NULL, 'PAYIZ'),
    (4, 1, 51, 'PAYIZ')

SELECT * FROM Grades
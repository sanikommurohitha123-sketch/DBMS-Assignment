Departments Table
CREATE TABLE Departments(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

 Students Table
CREATE TABLE Students(
    RollNo INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Gender VARCHAR(10),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

 Subjects Table
CREATE TABLE Subjects(
    SubjectID INT PRIMARY KEY,
    SubjectName VARCHAR(50)
);

 Student Marks Table
CREATE TABLE StudentMarks(
    RollNo INT,
    SubjectID INT,
    Semester INT,
    Marks INT,
    PRIMARY KEY (RollNo, SubjectID),
    FOREIGN KEY (RollNo) REFERENCES Students(RollNo),
    FOREIGN KEY (SubjectID) REFERENCES Subjects(SubjectID)
);
use Learning_ms
-- 1. Students Table
CREATE TABLE Students (
    StudentId INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    Phone VARCHAR(15),
    CreatedDateTime DATETIME,
    Status VARCHAR(20)
);


-- 2. Courses Table
CREATE TABLE Courses (
    CourseId INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Description VARCHAR(500),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    DurationWeeks INT,
    Level VARCHAR(30),
    Mode VARCHAR(30),
    Status VARCHAR(20),
    CreatedDateTime DATETIME,
    ModifiedDateTime DATETIME
);


-- 3. Trainers Table
CREATE TABLE Trainers (
    TrainerId INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    EmailId VARCHAR(100),
    MobileNo VARCHAR(15),
    Status VARCHAR(20),
    JoiningDate DATE,
    Experience INT,
    Expertise VARCHAR(200),
    CreatedDate DATETIME
);


-- 4. Enrollments Table
CREATE TABLE Enrollments (
    EnrollmentId INT IDENTITY(1,1) PRIMARY KEY,
    StudentId INT NOT NULL,
    CourseId INT NOT NULL,
    EnrollmentDate DATETIME,
    EnrollmentStatus VARCHAR(30),
    ExpiryDate DATETIME,
    CreatedDate DATETIME,

    FOREIGN KEY (StudentId)
        REFERENCES Students(StudentId),

    FOREIGN KEY (CourseId)
        REFERENCES Courses(CourseId)
);


-- 5. Payments Table
CREATE TABLE Payments (
    PaymentId INT IDENTITY(1,1) PRIMARY KEY,
    StudentId INT NOT NULL,
    CourseId INT NOT NULL,
    Amount DECIMAL(10,2),
    PaymentDate DATETIME,
    PaymentStatus VARCHAR(30),
    TransactionRef VARCHAR(100),
    CreatedDate DATETIME,

    FOREIGN KEY (StudentId)
        REFERENCES Students(StudentId),

    FOREIGN KEY (CourseId)
        REFERENCES Courses(CourseId)
);


-- 6. Trainer_Courses Table
CREATE TABLE Trainer_Courses (
    TrainerCourseId INT IDENTITY(1,1) PRIMARY KEY,
    TrainerId INT NOT NULL,
    CourseId INT NOT NULL,
    Status VARCHAR(20),
    CreatedDate DATETIME,

    FOREIGN KEY (TrainerId)
        REFERENCES Trainers(TrainerId),

    FOREIGN KEY (CourseId)
        REFERENCES Courses(CourseId)
);

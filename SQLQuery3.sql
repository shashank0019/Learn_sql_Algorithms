use learning_ms
INSERT INTO Students
(Name, Email, Phone, CreatedDateTime, Status)
VALUES
('Shashank Rao','shashank@gmail.com','9876543210','2024-10-01','Active'),
('Kavya Sharma','kavya@gmail.com','9876543211','2024-10-05','Active'),
('Ravi Kumar','ravi@gmail.com','9876543212','2024-10-10','Active'),
('Priya Nair','priya@gmail.com','9876543213','2024-10-15','Inactive'),
('Arjun Reddy','arjun@gmail.com','9876543214','2024-10-20','Active'),
('Sneha Patil','sneha@gmail.com','9876543215','2024-10-25','Active'),
('Manoj Gupta','manoj@gmail.com','9876543216','2024-11-01','Inactive'),
('Divya Rao','divya@gmail.com','9876543217','2024-11-05','Active');




INSERT INTO Courses
(Name, Description, Category, Price, DurationWeeks,
Level, Mode, Status, CreatedDateTime, ModifiedDateTime)
VALUES
('Java Full Stack','Java and Spring Boot development','Programming',25000,16,'Advanced','Online','Active','2024-10-01','2024-10-01'),

('Python Programming','Python fundamentals and projects','Programming',12000,8,'Beginner','Online','Active','2024-10-02','2024-10-02'),

('MERN Stack','MongoDB Express React Node','Web Development',30000,20,'Advanced','Offline','Active','2024-10-03','2024-10-03'),

('SQL Masterclass','SQL from basic to advanced','Database',8000,6,'Intermediate','Online','Active','2024-10-04','2024-10-04'),

('Data Analytics','Power BI and Tableau','Analytics',18000,12,'Intermediate','Offline','Active','2024-10-05','2024-10-05'),

('Cloud Computing','AWS and cloud fundamentals','Cloud',22000,14,'Advanced','Online','Inactive','2024-10-06','2024-10-06');






INSERT INTO Trainers
(Name, EmailId, MobileNo, Status, JoiningDate, Experience, Expertise, CreatedDate)
VALUES
('Rahul Sharma','rahul@gmail.com','9876500001','Active','2022-01-10',8,'Java, Spring Boot','2024-01-01'),

('Ananya Rao','ananya@gmail.com','9876500002','Active','2021-05-15',6,'Python, Machine Learning','2024-01-02'),

('Suresh Kumar','suresh@gmail.com','9876500003','Active','2020-08-20',10,'MERN Stack, React','2024-01-03'),

('Meena Iyer','meena@gmail.com','9876500004','Active','2023-02-10',5,'SQL, MySQL','2024-01-04'),

('Vijay Patil','vijay@gmail.com','9876500005','Inactive','2019-06-15',12,'Power BI, Tableau','2024-01-05');






INSERT INTO Enrollments
(StudentId, CourseId, EnrollmentDate, EnrollmentStatus, ExpiryDate, CreatedDate)
VALUES
(1,1,'2024-11-01','Active','2025-03-01','2024-11-01'),
(2,3,'2024-11-02','Active','2025-04-02','2024-11-02'),
(3,2,'2024-11-03','Completed','2025-01-03','2024-11-03'),
(4,4,'2024-11-04','Active','2025-01-04','2024-11-04'),
(5,1,'2024-11-05','Active','2025-03-05','2024-11-05'),
(6,5,'2024-11-06','Cancelled','2025-02-06','2024-11-06'),
(7,3,'2024-11-07','Active','2025-04-07','2024-11-07'),
(8,2,'2024-11-08','Completed','2025-01-08','2024-11-08'),
(1,4,'2024-11-09','Active','2025-01-09','2024-11-09'),
(2,5,'2024-11-10','Active','2025-02-10','2024-11-10');




INSERT INTO Payments
(StudentId, CourseId, Amount, PaymentDate, PaymentStatus, TransactionRef, CreatedDate)
VALUES
(1,1,25000,'2024-11-01','Success','TXN1001','2024-11-01'),
(2,3,30000,'2024-11-02','Success','TXN1002','2024-11-02'),
(3,2,12000,'2024-11-03','Success','TXN1003','2024-11-03'),
(4,4,8000,'2024-11-04','Pending','TXN1004','2024-11-04'),
(5,1,25000,'2024-11-05','Success','TXN1005','2024-11-05'),
(6,5,18000,'2024-11-06','Failed','TXN1006','2024-11-06'),
(7,3,30000,'2024-11-07','Success','TXN1007','2024-11-07'),
(8,2,12000,'2024-11-08','Success','TXN1008','2024-11-08'),
(1,4,8000,'2024-11-09','Success','TXN1009','2024-11-09'),
(2,5,18000,'2024-11-10','Pending','TXN1010','2024-11-10');



INSERT INTO Trainer_Courses
(TrainerId, CourseId, Status, CreatedDate)
VALUES
(1,1,'Active','2024-10-01'),
(2,2,'Active','2024-10-02'),
(3,3,'Active','2024-10-03'),
(4,4,'Active','2024-10-04'),
(5,5,'Inactive','2024-10-05'),
(1,4,'Active','2024-10-06'),
(2,5,'Active','2024-10-07'),
(3,1,'Active','2024-10-08');




SELECT * FROM Students;

SELECT * FROM Courses;

SELECT * FROM Trainers;

SELECT * FROM Enrollments;

SELECT * FROM Payments;

SELECT * FROM Trainer_Courses;
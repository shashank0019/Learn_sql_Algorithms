/* =====================================================================
   07. AGGREGATE FUNCTIONS
   COUNT(*), COUNT(column), COUNT(DISTINCT column), SUM, AVG, MIN, MAX, STRING_AGG
   (Whole-table results with WHERE. GROUP BY comes in the next topic.)
   Class questions : 10 (Medium, Complex)
   Homework        : 25 (5 Simple, 10 Medium, 10 Complex)
   Write your query below each question.
   ===================================================================== */

USE College_Management_Suystem;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Medium] The accounts office wants three numbers in one row: the total fees collected this year,
--     the average fee per student, and the number of students. Name the columns
--     TotalFees, AverageFee and StudentCount.
--     Table: Students
SELECT SUM(FeesPaid) AS TotalFees, AVG(FeesPaid) AS AverageFee , COUNT(StudentID) AS StudentCount
FROM Students;


-- Q2. [Medium] How many students have a phone number, and how many students are there in total?
--     Show both in one row, in columns called WithPhone and TotalStudents.
--     Table: Students
SELECT Count(phone) AS WithPhone, COUNT(StudentID) AS TotalStudents
FROM Students;



-- Q3. [Medium] Show the highest and the lowest CGPA among CSE students (DeptId 1),
--     in columns called HighestCGPA and LowestCGPA.

--     Table: Students
SELECT MAX(CGPA) AS HighestCGPA ,MIN(CGPA) AS LowestCGPA
FROM Students
WHERE DeptId =1;


-- Q4. [Medium] How many different cities do our students come from? Show the number in a column called Cities.
--     Table: Students

SELECT COUNT(DISTINCT city)
FROM Students;


-- Q5. [Medium] Show the first names of all teachers in the CSE department (DeptId 1) in one line,
--     separated by a comma and a space, in a column called CSETeachers.
--     Table: Teachers
select STRING_AGG(firstname,', ') AS firstname
from Students
where deptId = 1;



-- Q6. [Complex] The principal wants to know the gap between the highest and the lowest monthly salary.
--     Show MaxSalary, MinSalary and the difference in a column called SalaryGap.
--     Table: Teachers
SELECT MIN(Salary)AS minsal, MAX(salary) AS maxsal,MAX(salary)-MIN(salary) AS SalaryGap
from Teachers


-- Q7. [Complex] What percentage of CSE students (DeptId 1) already have a CGPA? Use COUNT(CGPA) and COUNT(*),
--     and show the result in a column called PercentWithCGPA. Run it once multiplying by 100
--     and once by 100.0. Why are the two answers different?
--     Table: Students
SELECT COUNT(CGPA)*100/COUNT(*) AS PercentWithCGP
FROM Students
where DeptId = 1;

SELECT COUNT(CGPA)*100.0/COUNT(*) AS PercentWithCGP
FROM Students
where DeptId = 1;



-- Q8. [Complex] Show AVG(CGPA) and SUM(CGPA) / COUNT(*) side by side. Why are the two numbers different?
--     Which one is the correct average CGPA of the students who have results?
--     Table: Students
SELECT AVG(CGPA)/ COUNT(*) AS AVGCOUNT, SUM(CGPA)/ COUNT(*) AS SUMCOUNT
FROM Students;


-- Q9. [Complex] The office wants to email every Inactive student at once. Make one line of their email
--     addresses separated by a semicolon and a space (ready to paste into the To box),
--     in alphabetical order. Name the column InactiveEmails.
--     Table: Students
SELECT string_agg(email,',   ') within group(order by email)from students
Where Status ='inactive';


-- Q10. [Complex] Show the average experience of teachers with AVG(ExperienceYears). Why is the answer a whole
--      number? Change the query so that it shows the exact average with decimals.
--      Table: Teachers
select AVG(ExperienceYears) as experinece,sum(ExperienceYears*1.0)/count(*) as total
from Teachers




/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] How many teachers work in the college? Show the number in a column called TeacherCount.
--      Table: Teachers
SELECT COUNT(*) as teachercount from Teachers;


-- HW2. [Simple] What is the highest monthly salary paid to a teacher? Name the column HighestSalary.
--      Table: Teachers
select max(salary) as HighestSalary from Teachers;


-- HW3. [Simple] What is the total monthly salary paid to all teachers? Name the column TotalSalary.
--      Table: Teachers
select sum(salary) as totalSalary from Teachers;


-- HW4. [Simple] What is the average CGPA of our students? Name the column AverageCGPA.
--      Table: Students
select AVG(CGPA) as AverageCGPA from Students;



-- HW5. [Simple] In which year was the oldest department established? Name the column OldestYear.
--      Table: Departments


-- HW6. [Medium] How many students are Inactive? Name the column InactiveStudents.
--      Table: Students
select count(*) as InactiveStudents from Students
where status = 'Inactive';


-- HW7. [Medium] How many female students are there in AIML (DeptId 7)?
--      Table: Students
select count(*) as feamlas from Students
where deptid =7;


-- HW8. [Medium] What is the average monthly salary of Assistant Professors?
--      Table: Teachers


-- HW9. [Medium] Show the earliest and the latest JoiningDate of teachers in one row,
--      in columns called FirstJoined and LastJoined.
--      Table: Teachers


-- HW10. [Medium] How many different designations do our teachers have?
--       Table: Teachers


-- HW11. [Medium] What is the total fee paid this year by students admitted through the Management quota?
--       Table: Students


-- HW12. [Medium] Show the date of birth of the oldest and the youngest student in one row,
--       in columns called OldestDOB and YoungestDOB.
--       Table: Students


-- HW13. [Medium] How many students have not been given a mentor yet?
--       Table: Students


-- HW14. [Medium] Show the first names of the teachers who live in Mangaluru in one line,
--       separated by a comma and a space, in a column called MangaluruTeachers.
--       Table: Teachers


-- HW15. [Medium] What is the highest CGPA among students from outside Karnataka?
--       Table: Students


-- HW16. [Complex] HR wants a one-row salary report: number of teachers, total monthly salary, average salary,
--       highest salary and lowest salary. Give each column a clear name.
--       Table: Teachers


-- HW17. [Complex] Salary is stored per month. What is the college's total salary bill for a full year?
--       Name the column AnnualSalaryBill.
--       Table: Teachers


-- HW18. [Complex] What percentage of students from Bengaluru have a phone number? Name the column PercentWithPhone.
--       (Remember the 100 vs 100.0 lesson from class.)
--       Table: Students


-- HW19. [Complex] How many students have no phone number? Find the answer WITHOUT using WHERE,
--       using only COUNT.
--       Table: Students


-- HW20. [Complex] Show AVG(FeesPaid), AVG(DISTINCT FeesPaid), COUNT(FeesPaid) and COUNT(DISTINCT FeesPaid)
--       in one row. Why are the two averages different?
--       Table: Students


-- HW21. [Complex] How many years apart were the oldest and the newest departments established?
--       Name the column YearsApart.
--       Table: Departments


-- HW22. [Complex] Make one line of the full names of all Professors (FirstName, a space, LastName), separated by
--       ' | ', with the most experienced first. If two have the same experience, put them in
--       alphabetical order of FirstName. Name the column Professors.
--       Table: Teachers
SELECT
    STRING_AGG(FirstName + ' ' + LastName, ' | ')
    WITHIN GROUP (ORDER BY Experienceyears DESC, FirstName ASC) AS Professors
FROM Teachers
WHERE Designation = 'Professor';

-- HW23. [Complex] Is any student from Goa? Show COUNT(*), SUM(FeesPaid) and AVG(CGPA) for students from Goa.
--       Why does COUNT return 0 while SUM and AVG return NULL?
--       Table: Students
select COUNT(*) as number, SUM(FeesPaid) as fees, AVG(CGPA) as gpa
from students
where city = 'goa';


-- HW24. [Complex] Make one sentence like:  23 teachers earn between 60000.00 and 245000.00 a month
--       in a column called SalarySummary.
--       Table: Teachers
SELECT
    COUNT(*) AS TeacherCount,
    MIN(Salary) AS MinimumSalary,
    MAX(Salary) AS MaximumSalary
FROM Teachers
WHERE Salary BETWEEN 60000.00 AND 245000.00;



-- HW25. [Complex] Some first-year students don't have a mentor yet. In one row, show how many there are
--       (column NoMentorCount) and their first names in one line, A to Z (column Names).
--       Table: Students
select count(*) as NoMentorCount, string_agg(firstname,', ') as columnNames
from Students
where mentorid IS null;

alter view vw_getstudentdetails 
as
select s.firstname,d.deptname,  t.firstname as mentorname from Students s
left join departments d
on d.deptid = s.deptid
left join teachers t
on t.deptid = s.deptid

alter view vw_getteachersdetails
as 
select * from vw_getstudentdetails



---function


alter FUNCTION dbo.fn_getAfterTaxSalary
(
    @teacherid INT
)
RETURNS INT
AS
BEGIN
    DECLARE @output INT;

    SELECT @output = Salary - (0.3 * Salary)
    FROM Teachers
    WHERE TeacherId = @teacherid;

    RETURN @output;
END;
select * from  fn_getAfterTaxSalary;
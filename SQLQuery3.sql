USE [College_Management_Suystem]
GO

/****** Object:  UserDefinedFunction [dbo].[fn_getAfterTaxSalary]    Script Date: 29-12-2026 17:27:10 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

ALTER FUNCTION [dbo].[fn_getAfterTaxSalary]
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
GO


//write a func input is department id and output is department details 


alter FUNCTION dn_getdeptDetails
(
    @deptid INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT *
    FROM Departments
    WHERE DeptId = @deptid
);
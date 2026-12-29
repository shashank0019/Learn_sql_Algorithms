select * from vw_getstudentdetails ;
select * from vw_getteachersdetails
select * from  dbo.fn_getAfterTaxSalary(101)--scalar


select * from dn_getdeptDetails(1)--tabular



exec so_onboardDepartment
@Deptid=10,
@deptname='supportn',
@DeptCode ='it ',
@Block = 'A',
@establishedyear = 2004


select * from departments
alter procedure so_onboardDepartment
(
@Deptid int,
@DeptName varchar(50),
@DeptCode varchar(10),
@Block char(1),
@establishedyear smallint
)
as 
begin
delete from departments where deptid = @deptid
insert into departments values(@Deptid,@deptname,@DeptCode,@Block,@establishedyear)
select * from departments
select * from teachers


end



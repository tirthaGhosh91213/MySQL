use mysqltirtha;
select * from Emp;
select * from EmployeeDetails ;
-- select replace(FullName,' ','-') as name from Emp;
-- select concat(ManagerId,EmpId) as newId from Emp;
-- select mid(FullName,1,locate(' ',FullName)) as name from Emp;
-- UPDATE Emp SET FullName = LTRIM(RTRIM(FullName)) where EmpId>0;
select a.FullName from Emp a inner join EmployeeDetails b on a.EmpId=b.EmpId where b.Salary between 5000 and 10000 ;
-- select * from Emp where year(DateOfJoining)='2022';
-- select Project , count(EmpId) as countEmp from EmployeeDetails group by Project order by countEmp desc;
-- select * from Emp where ManagerId in (select ManagerId from Emp group by ManagerId having count(ManagerId)>1);
-- select * from (select * , row_number() over(order by EmpId) as rn from Emp)t where rn%2=1;

select * from Emp where mod(EmpId,2)=0;
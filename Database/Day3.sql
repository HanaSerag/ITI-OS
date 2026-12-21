SELECT
    d.DeptID,
    d.DeptName,
    d.MgrEmpID,
    e.FName,
    e.LName
FROM Department AS d
INNER JOIN Employee AS e
    ON d.MgrEmpID = e.EmpID;
    
select 
cf.*,
e.FName as EmployeeFirstName,
e.LName as EmployeeLastName
FROM CrewFamilyMember AS cf
inner join Employee as e
on cf.EmpID=e.EmpID;

select
cf.MemberName,
cf.sex
from crewfamilymember as cf
inner join employee as e
on cf.EmpID = e.EmpID
where cf.sex='F' 
and e.sex='F'
union
select
cf.MemberName,
cf.sex
from crewfamilymember as cf
inner join employee as e
on cf.EmpID = e.EmpID
where cf.sex='M' 
and e.sex='M';

select
flightno,
flightName,
destination
from flight
where destination = 'Cairo'
or destination ='Hurghada' ;

select*
from flight
where FlightName like 'S%';

select
e.Fname,
e.lname
from employee as e
inner join flightassignment as fa
on e.EmpID=fa.EmpID
inner join flight as f 
on fa.FlightNo=f.FlightNo
where e.DeptID=20
and f.FlightName='Oasis Route'
and fa.HoursPerWeek>=10;

SELECT
    FName,
    LName
FROM Employee
WHERE SuperEmpID = 101001;

select 
f.flightname,
sum(fa.hoursperweek)as totalhoursperweek
from flight as f
left join flightassignment as fa 
on f.FlightNo = fa.FlightNo
group by f.FlightNo,f.FlightName;

SELECT
    e.FName,
    e.LName,
    f.FlightName
FROM Employee AS e
INNER JOIN FlightAssignment AS fa
    ON e.EmpID = fa.EmpID
INNER JOIN Flight AS f
    ON fa.FlightNo = f.FlightNo
ORDER BY f.FlightName;

select *
from department
where MgrEmpID=(
select min(MgrEmpID)
from department
);

SELECT
    d.DeptName,
    MAX(e.Salary) AS MaxSalary,
    MIN(e.Salary) AS MinSalary,
    AVG(e.Salary) AS AvgSalary
FROM Department AS d
LEFT JOIN Employee AS e
    ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.DeptName;

SELECT
    e.LName
FROM Employee AS e
INNER JOIN Department AS d
    ON e.EmpID = d.MgrEmpID
WHERE NOT EXISTS (
    SELECT 1
    FROM CrewFamilyMember AS cf
    WHERE cf.EmpID = e.EmpID
);

SELECT
    d.DeptID,
    d.DeptName,
    COUNT(e.EmpID) AS EmployeeCount
FROM Department AS d
LEFT JOIN Employee AS e
    ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.DeptName
HAVING AVG(e.Salary) < (
    SELECT AVG(Salary)
    FROM Employee
);

SELECT
    d.DeptName,
    f.Origin,
    COUNT(f.FlightNo) AS FlightCount
FROM Department AS d
INNER JOIN Flight AS f
    ON d.DeptID = f.DeptID
GROUP BY d.DeptName, f.Origin;

SELECT
    fa.EmpID,
    fa.FlightNo,
    e.DeptID
FROM FlightAssignment AS fa
INNER JOIN Employee AS e
    ON fa.EmpID = e.EmpID
INNER JOIN Flight AS f
    ON fa.FlightNo = f.FlightNo;
    
SELECT
    d.DeptName,
    COUNT(f.FlightNo) AS FlightCount
FROM Department AS d
LEFT JOIN Flight AS f
    ON d.DeptID = f.DeptID
GROUP BY d.DeptID, d.DeptName;    

SELECT
    DeptID,
    AVG(COALESCE(Salary, 0)) AS AvgSalary
FROM Employee
GROUP BY DeptID;
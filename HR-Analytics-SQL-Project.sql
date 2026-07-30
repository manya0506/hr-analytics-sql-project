Create Database HR_Project;
Use HR_Project;

Create table employees (
Eid INT Primary Key,
Ename Varchar (50),
Department Varchar (50),
Salary INT, 
JoiningDate date );

Create table Attendance (
Eid INT,
TodaysDate DATE,
EStatus Varchar(20) );

Create table Performance (
Eid INT,
Rating INT,
ReviewDate DATE );

Create table Attrition (
Eid INT,
ExitDate Date,
Reason Varchar(50) );

Select * from employees;
Drop table employees;
Drop table attendance;
Drop table attrition;
Drop table performance;

Select * from employees;
Select * from attendance;
Select * from performance;
Select * from attrition;

#Total Employees 
Select count(*) from employees;

#Employees in each department
Select Department,
count(*) from employees
Group by Department;

#Average salary per department/ which dep is paid more/less
Select Department, avg(salary) from employees group by department;

#Attrition Rate 
Select (count(a.EmployeeID) * 100 / count(e.employeeID)) AS Attrition_Rate
From employees e
Left Join attrition a
ON e.employeeID = a.EmployeeID;

#Max left from a department/ Department with highest attrition 
Select e.department, count(*) as Total_left from employees e
Join attrition a 
on e.EmployeeID =a.EmployeeID
Group by e.department;

#Attrition_reason
select Reason, count(*) from attrition group by reason;

#Top_Performer 
Select e.Name, e.department, p.rating from employees e
join performance p
on e.employeeID = p.EmployeeID
Order by p.rating desc;

#Avg performancw by department 
select e.Department, Avg(p.rating) from employees e
join performance p
on e.employeeID = p.EmployeeID
Group By e.Department;

#Attendance %
Select EmployeeID,sum(case when status = 'Present' then 1 else 0 END) * 100.0/ Count(*) as attendance_percentage
from Attendance
Group by EmployeeID;

#Employees with Low Attendance 
Select employeeID, sum(case when status = 'Present' then 1 else 0 end)*100/count(*) as attendance_percentage
from attendance
group by employeeID having attendance_percentage < 50;

#Rank employees by performance

Select e.name, p.rating,
Dense_Rank () over (order by p.rating Desc) as rank_position
from employees e
Join performance p
on e.EmployeeID = p.EmployeeID;

#compare Salary Vs Performance 
Select e.name,e.salary,p.rating from employees e
join performance p
on e.employeeID = p.employeeID;



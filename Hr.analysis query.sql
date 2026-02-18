use hr;
CREATE TABLE Employees (
    Employee_ID Varchar Primary Key,
    Name VARCHAR(50),
    Department VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2),
    Join_Date DATE,
    Attrition_Status VARCHAR(5),
    Age_Group VARCHAR(10),
    Salary_Band VARCHAR(10)
);
select * from hr.dbo.employees
drop table dbo.employees
drop table dbo.employee_performance

Create Table Employee_performance(
    Employee_ID Varchar Foreign Key References Employees(Employee_ID),
    Training_Hours INT,
    Performance_Score INT,
    Overtime_Hours INT,
    Promotion_Status VARCHAR(3)
);
select * from hr.dbo.employee_performance

select employee_id, count(*) from hr.dbo.employees
group by employee_id
having count(*)> 1

SELECT e.Employee_ID, e.Department, e.Attrition_Status,
       p.Performance_Score, p.Training_Hours, p.Promotion_Status
FROM hr.dbo.employees e
JOIN hr.dbo.employee_performance p
ON e.Employee_ID = p.Employee_ID;

SELECT 
    COUNT(CASE WHEN Attrition_Status='1' THEN 1 END)*100 / COUNT(*) as AttritionRate
FROM employees;

SELECT Department, COUNT(*) AS Attrition_Count
FROM employees
WHERE Attrition_Status='1'
GROUP BY Department;

SELECT Performance_Score, COUNT(*) AS Promoted
FROM employee_performance
WHERE Promotion_Status='1'
GROUP BY Performance_Score;

SELECT 
    CASE WHEN Training_Hours > 40 THEN 'High Training' ELSE 'Low Training' END AS Training_Level,
    COUNT(*) AS Attrition_Count
FROM employees e
JOIN employee_performance p
ON e.Employee_ID = p.Employee_ID
WHERE e.Attrition_Status='1'
GROUP BY CASE WHEN Training_Hours > 40 THEN 'High Training' ELSE 'Low Training' END;




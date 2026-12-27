-- Top 2 highest salary per department
SELECT * FROM (
  SELECT Emp_Name, Dept, Salary,
  ROW_NUMBER() OVER (PARTITION BY Dept ORDER BY Salary DESC) as rn
  FROM Employees
) t WHERE rn <= 2;

-- Running Total
SELECT Emp_Name, Salary,
SUM(Salary) OVER (ORDER BY Emp_Name ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) as Running_Total
FROM Employees;

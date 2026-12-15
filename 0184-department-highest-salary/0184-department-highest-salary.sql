WITH sample AS(
    SELECT d.name AS Department, e.name AS Employee, e.salary AS Salary, 
    DENSE_RANK() OVER (PARTITION BY d.id ORDER BY e.salary DESC) AS rnk FROM Employee e
    INNER JOIN Department d ON d.id=e.departmentID
)
SELECT Department, Employee, Salary FROM sample WHERE rnk=1;
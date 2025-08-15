SELECT d.deptName, e.name, e.salary
FROM Employee e
JOIN Department d ON e.deptId = d.deptId
WHERE (
    SELECT COUNT(DISTINCT e2.salary)
    FROM Employee e2
    WHERE e2.deptId = e.deptId
      AND e2.salary > e.salary
) < 3
ORDER BY d.deptName, e.salary DESC;

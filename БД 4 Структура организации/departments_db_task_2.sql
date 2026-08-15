WITH RECURSIVE employee_hierarchy AS (
    SELECT
        e.EmployeeID,
        e.Name,
        e.ManagerID,
        e.DepartmentID,
        e.RoleID
    FROM Employees e
    WHERE e.EmployeeID = 1
    UNION ALL
    SELECT
        e.EmployeeID,
        e.Name,
        e.ManagerID,
        e.DepartmentID,
        e.RoleID
    FROM Employees e
    JOIN employee_hierarchy eh ON e.ManagerID = eh.EmployeeID
)
SELECT
    eh.EmployeeID,
    eh.Name,
    eh.ManagerID,
    d.DepartmentName,
    r.RoleName,
    STRING_AGG(DISTINCT p.ProjectName, ', ') AS ProjectNames,
    STRING_AGG(t.TaskName, ', ') AS TaskNames,
    COUNT(t.TaskID) AS TotalTasks,
    COALESCE(sub.DirectSubordinatesCount, 0) AS DirectSubordinatesCount
FROM employee_hierarchy eh
JOIN Departments d ON eh.DepartmentID = d.DepartmentID
JOIN Roles r ON eh.RoleID = r.RoleID
LEFT JOIN Projects p ON eh.DepartmentID = p.DepartmentID
LEFT JOIN Tasks t ON eh.EmployeeID = t.AssignedTo
LEFT JOIN (
    SELECT ManagerID, COUNT(*) AS DirectSubordinatesCount
    FROM Employees
    GROUP BY ManagerID
) sub ON eh.EmployeeID = sub.ManagerID
GROUP BY
    eh.EmployeeID,
    eh.Name,
    eh.ManagerID,
    d.DepartmentName,
    r.RoleName,
    sub.DirectSubordinatesCount
ORDER BY
    eh.Name;
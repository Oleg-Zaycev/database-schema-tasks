WITH direct_subordinates AS (
    SELECT ManagerID, COUNT(*) AS DirectSubordinatesCount
    FROM Employees
    WHERE ManagerID IS NOT NULL
    GROUP BY ManagerID
)
SELECT
    e.EmployeeID,
    e.Name AS EmployeeName,
    e.ManagerID,
    d.DepartmentName,
    r.RoleName,
    STRING_AGG(DISTINCT p.ProjectName, ', ') AS ProjectNames,
    STRING_AGG(t.TaskName, ', ') AS TaskNames,
    COALESCE(ds.DirectSubordinatesCount, 0) AS TotalSubordinates
FROM Employees e
JOIN Roles r ON e.RoleID = r.RoleID
JOIN Departments d ON e.DepartmentID = d.DepartmentID
LEFT JOIN Projects p ON e.DepartmentID = p.DepartmentID
LEFT JOIN Tasks t ON e.EmployeeID = t.AssignedTo
LEFT JOIN direct_subordinates ds ON e.EmployeeID = ds.ManagerID
WHERE r.RoleName = 'Менеджер'
  AND COALESCE(ds.DirectSubordinatesCount, 0) > 0
GROUP BY
    e.EmployeeID,
    e.Name,
    e.ManagerID,
    d.DepartmentName,
    r.RoleName,
    ds.DirectSubordinatesCount
ORDER BY e.Name;
-- Report 1: Project and Project Manager Report
SELECT
    p.ProjectID,
    p.ProjectName,
    e.FirstName || ' ' || e.LastName AS ProjectManager,
    p.Status,
    p.StartDate,
    p.EndDate,
    p.Budget
FROM Projects p
INNER JOIN Employees e
    ON p.ManagerID = e.EmployeeID
ORDER BY p.ProjectID;
-- Report 2: Employee Project Allocation Report
SELECT
    e.EmployeeID,
    e.FirstName || ' ' || e.LastName AS EmployeeName,
    e.Department,
    p.ProjectName,
    a.AllocationPercentage,
    a.AssignmentStatus
FROM Assignments a
INNER JOIN Employees e
    ON a.EmployeeID = e.EmployeeID
INNER JOIN Projects p
    ON a.ProjectID = p.ProjectID
WHERE a.AssignmentStatus IN ('Active', 'Planned')
ORDER BY e.EmployeeID;
-- Report 3: Project Budget and Status Report
SELECT
    ProjectID,
    ProjectName,
    Status,
    Budget,
    EndDate
FROM Projects
ORDER BY Budget DESC;
-- Report 4: Project Task Progress Report
SELECT
    p.ProjectName,
    t.TaskName,
    e.FirstName || ' ' || e.LastName AS AssignedEmployee,
    t.Status AS TaskStatus,
    t.CompletionPercentage,
    t.DueDate
FROM Tasks t
INNER JOIN Projects p
    ON t.ProjectID = p.ProjectID
LEFT JOIN Employees e
    ON t.AssignedTo = e.EmployeeID
ORDER BY p.ProjectID, t.TaskID;
-- Report 5: Overdue Projects Report
SELECT
    ProjectID,
    ProjectName,
    EndDate,
    Status,
    Budget
FROM Projects
WHERE EndDate < date('now')
  AND Status != 'Completed'
ORDER BY EndDate;
-- Report 6: Resource Utilization Report
SELECT
    e.EmployeeID,
    e.FirstName || ' ' || e.LastName AS EmployeeName,
    e.Department,
    SUM(a.AllocationPercentage) AS TotalAllocationPercentage
FROM Employees e
INNER JOIN Assignments a
    ON e.EmployeeID = a.EmployeeID
WHERE a.AssignmentStatus = 'Active'
GROUP BY
    e.EmployeeID,
    e.FirstName,
    e.LastName,
    e.Department
ORDER BY TotalAllocationPercentage DESC;
-- Report 7: Project Completion Summary
SELECT
    p.ProjectID,
    p.ProjectName,
    COUNT(t.TaskID) AS TotalTasks,
    ROUND(AVG(t.CompletionPercentage), 2) AS AverageCompletion
FROM Projects p
LEFT JOIN Tasks t
    ON p.ProjectID = t.ProjectID
GROUP BY
    p.ProjectID,
    p.ProjectName
ORDER BY p.ProjectID;
-- Report 8: Project Milestone Tracking
SELECT
    p.ProjectName,
    m.MilestoneName,
    m.DueDate,
    m.Status AS MilestoneStatus
FROM Milestones m
INNER JOIN Projects p
    ON m.ProjectID = p.ProjectID
ORDER BY m.DueDate;
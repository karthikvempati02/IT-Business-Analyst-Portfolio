-- Validation 1: Identify employees with more than 100% active allocation
SELECT
    e.EmployeeID,
    e.FirstName || ' ' || e.LastName AS EmployeeName,
    SUM(a.AllocationPercentage) AS TotalAllocation
FROM Employees e
INNER JOIN Assignments a
    ON e.EmployeeID = a.EmployeeID
WHERE a.AssignmentStatus = 'Active'
GROUP BY
    e.EmployeeID,
    e.FirstName,
    e.LastName
HAVING SUM(a.AllocationPercentage) > 100;
-- Validation 2: Identify projects with missing required information
SELECT
    ProjectID,
    ProjectName,
    Status,
    StartDate,
    EndDate
FROM Projects
WHERE ProjectName IS NULL
   OR Status IS NULL
   OR StartDate IS NULL
   OR EndDate IS NULL;
   -- Validation 3: Identify invalid task completion percentages
SELECT
    TaskID,
    TaskName,
    CompletionPercentage
FROM Tasks
WHERE CompletionPercentage < 0
   OR CompletionPercentage > 100
   OR CompletionPercentage IS NULL;
   -- Validation 4: Identify invalid assignment allocation percentages
SELECT
    AssignmentID,
    EmployeeID,
    ProjectID,
    AllocationPercentage
FROM Assignments
WHERE AllocationPercentage <= 0
   OR AllocationPercentage > 100
   OR AllocationPercentage IS NULL;
   -- Validation 5: Identify projects without active employee assignments
SELECT
    p.ProjectID,
    p.ProjectName,
    p.Status
FROM Projects p
LEFT JOIN Assignments a
    ON p.ProjectID = a.ProjectID
    AND a.AssignmentStatus = 'Active'
WHERE a.AssignmentID IS NULL;
-- Validation 6: Identify tasks without assigned employees
SELECT
    TaskID,
    ProjectID,
    TaskName,
    Status
FROM Tasks
WHERE AssignedTo IS NULL;

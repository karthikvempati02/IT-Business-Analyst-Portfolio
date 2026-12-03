-- Query 1: Retrieve all projects
SELECT *
FROM Projects;
-- Query 2: Retrieve projects that are in progress
SELECT *
FROM Projects
WHERE Status = 'In Progress';
-- Query 3: Identify overdue projects
SELECT ProjectID, ProjectName, EndDate, Status
FROM Projects
WHERE Status = 'Overdue';
-- Query 4: Count total projects
SELECT COUNT(*) AS TotalProjects
FROM Projects;
-- Query 5: Calculate total project budget
SELECT SUM(Budget) AS TotalProjectBudget
FROM Projects;
-- Query 6: Calculate average project budget
SELECT AVG(Budget) AS AverageProjectBudget
FROM Projects;
-- Query 7: Find projects with budgets greater than 40000
SELECT ProjectName, Budget
FROM Projects
WHERE Budget > 40000;
-- Query 8: Sort projects by budget (highest to lowest)
SELECT ProjectName, Budget
FROM Projects
ORDER BY Budget DESC;
-- Query 9: Find projects within a budget range
SELECT ProjectName, Budget
FROM Projects
WHERE Budget BETWEEN 30000 AND 60000;
-- Query 10: Find projects that are not completed
SELECT ProjectName, Status
FROM Projects
WHERE Status != 'Completed';
-- Query 11: Find projects with selected statuses
SELECT ProjectName, Status
FROM Projects
WHERE Status IN ('In Progress', 'Planning');
-- Query 12: Search projects by name
SELECT ProjectID, ProjectName, Status
FROM Projects
WHERE ProjectName LIKE '%CRM%';
-- Query 13: Count projects by status
SELECT Status, COUNT(*) AS ProjectCount
FROM Projects
GROUP BY Status;
-- Query 14: Show statuses with more than one project
SELECT Status, COUNT(*) AS ProjectCount
FROM Projects
GROUP BY Status
HAVING COUNT(*) > 1;
-- Query 15: Count employees by department
SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department
ORDER BY EmployeeCount DESC;
-- Query 16: Find available employees
SELECT EmployeeID, FirstName, LastName, Department, AvailabilityStatus
FROM Employees
WHERE AvailabilityStatus = 'Available';
-- Query 17: Find unavailable employees
SELECT EmployeeID, FirstName, LastName, Department
FROM Employees
WHERE AvailabilityStatus = 'Unavailable';
-- Query 18: Calculate average task completion
SELECT AVG(CompletionPercentage) AS AverageTaskCompletion
FROM Tasks;
-- Query 19: Count tasks by status
SELECT Status, COUNT(*) AS TaskCount
FROM Tasks
GROUP BY Status;
-- Query 20: Find tasks that are not completed
SELECT TaskID, ProjectID, TaskName, Status
FROM Tasks
WHERE Status != 'Completed';

-- Insert sample project records
INSERT INTO Projects
(ProjectID, ProjectName, Description, StartDate, EndDate, Status, Budget, ManagerID)
VALUES
(101, 'EPRMS Implementation', 'Enterprise project and resource management system implementation', '2026-12-01', '2027-03-10', 'In Progress', 50000, 201),
(102, 'CRM Enhancement', 'Customer relationship management system enhancement', '2026-12-05', '2027-04-15', 'In Progress', 30000, 202),
(103, 'HR Portal Development', 'Internal employee self-service portal development', '2026-12-10', '2027-05-20', 'Planning', 40000, 201),
(104, 'Mobile Application', 'Development of a company mobile application', '2026-11-15', '2027-02-28', 'In Progress', 70000, 203),
(105, 'Website Redesign', 'Corporate website redesign and modernization', '2026-10-01', '2026-11-30', 'Overdue', 20000, 202);
-- Insert sample employee records
INSERT INTO Employees
(EmployeeID, FirstName, LastName, Email, Department, JobTitle, AvailabilityStatus, ManagerID)
VALUES
(201, 'John', 'Smith', 'john.smith@example.com', 'IT', 'Project Manager', 'Assigned', NULL),
(202, 'Sarah', 'Johnson', 'sarah.johnson@example.com', 'IT', 'Project Manager', 'Assigned', NULL),
(203, 'Michael', 'Brown', 'michael.brown@example.com', 'IT', 'Project Manager', 'Assigned', NULL),
(204, 'David', 'Wilson', 'david.wilson@example.com', 'Development', 'Software Developer', 'Available', 201),
(205, 'Emily', 'Davis', 'emily.davis@example.com', 'QA', 'QA Analyst', 'Available', 202),
(206, 'Robert', 'Miller', 'robert.miller@example.com', 'Development', 'Software Developer', 'Assigned', 201),
(207, 'Jessica', 'Taylor', 'jessica.taylor@example.com', 'HR', 'HR Specialist', 'Available', NULL),
(208, 'Daniel', 'Anderson', 'daniel.anderson@example.com', 'Development', 'Software Developer', 'Unavailable', 203);
-- Insert sample employee project assignments
INSERT INTO Assignments
(AssignmentID, ProjectID, EmployeeID, AssignedDate, AllocationPercentage, AssignmentStatus)
VALUES
(301, 101, 204, '2026-12-01', 60, 'Active'),
(302, 101, 205, '2026-12-01', 40, 'Active'),
(303, 102, 206, '2026-12-05', 70, 'Active'),
(304, 104, 208, '2026-11-15', 50, 'Active'),
(305, 103, 207, '2026-12-10', 30, 'Planned'),
(306, 105, 204, '2026-10-01', 40, 'Completed');
-- Insert sample project task records
INSERT INTO Tasks
(TaskID, ProjectID, TaskName, Description, AssignedTo, StartDate, DueDate, Status, CompletionPercentage)
VALUES
(401, 101, 'Requirements Gathering', 'Collect and document business requirements', 204, '2026-12-01', '2026-12-05', 'Completed', 100),
(402, 101, 'Requirements Documentation', 'Prepare the business requirements document', 205, '2026-12-03', '2026-12-10', 'In Progress', 60),
(403, 101, 'Database Design', 'Design the relational database structure', 204, '2026-12-06', '2026-12-15', 'In Progress', 40),
(404, 102, 'CRM Requirements Analysis', 'Analyze current CRM functionality', 206, '2026-12-05', '2026-12-12', 'Completed', 100),
(405, 102, 'CRM Interface Design', 'Prepare the enhanced CRM interface design', 206, '2026-12-10', '2026-12-20', 'In Progress', 50),
(406, 103, 'HR Portal Planning', 'Define HR portal requirements and scope', 207, '2026-12-10', '2026-12-18', 'Not Started', 0),
(407, 104, 'Mobile App Development', 'Develop the core mobile application', 208, '2026-11-15', '2026-12-20', 'In Progress', 30),
(408, 105, 'Website Redesign Review', 'Review and finalize website redesign', 204, '2026-10-01', '2026-11-25', 'Completed', 100);
-- Insert sample project milestone records
INSERT INTO Milestones
(MilestoneID, ProjectID, MilestoneName, Description, DueDate, Status)
VALUES
(501, 101, 'Requirements Review', 'Review and approve project requirements', '2026-12-20', 'Not Started'),
(502, 101, 'Database Design Approval', 'Review and approve database design', '2026-12-25', 'Not Started'),
(503, 102, 'CRM Requirements Approval', 'Approve CRM enhancement requirements', '2026-12-15', 'Completed'),
(504, 102, 'CRM Development Completion', 'Complete CRM enhancement development', '2027-01-15', 'In Progress'),
(505, 103, 'HR Portal Design Approval', 'Approve HR portal design', '2027-01-05', 'Not Started'),
(506, 104, 'Mobile App Testing', 'Complete mobile application testing', '2027-01-20', 'Not Started'),
(507, 105, 'Website Redesign Completion', 'Complete the website redesign', '2026-11-30', 'Completed');

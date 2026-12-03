.headers on
.mode csv

.once "Power BI Data/Projects.csv"
SELECT * FROM Projects;

.once "Power BI Data/Employees.csv"
SELECT * FROM Employees;

.once "Power BI Data/Assignments.csv"
SELECT * FROM Assignments;

.once "Power BI Data/Tasks.csv"
SELECT * FROM Tasks;

.once "Power BI Data/Milestones.csv"
SELECT * FROM Milestones;

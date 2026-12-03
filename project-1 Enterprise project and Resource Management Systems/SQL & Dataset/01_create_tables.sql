-- Enable foreign key enforcement
PRAGMA foreign_keys = ON;
-- Remove existing empty tables before recreating them
DROP TABLE IF EXISTS Assignments;
DROP TABLE IF EXISTS Tasks;
DROP TABLE IF EXISTS Milestones;
DROP TABLE IF EXISTS Projects;
DROP TABLE IF EXISTS Employees;

-- Create the Projects table
CREATE TABLE IF NOT EXISTS Projects (
    ProjectID INTEGER PRIMARY KEY,
    ProjectName TEXT NOT NULL,
    Description TEXT,
    StartDate TEXT,
    EndDate TEXT,
    Status TEXT NOT NULL,
    Budget NUMERIC,
    ManagerID INTEGER,
    FOREIGN KEY (ManagerID) REFERENCES Employees(EmployeeID)
);
-- Create the Employees table
CREATE TABLE IF NOT EXISTS Employees (
    EmployeeID INTEGER PRIMARY KEY,
    FirstName TEXT NOT NULL,
    LastName TEXT NOT NULL,
    Email TEXT UNIQUE NOT NULL,
    Department TEXT,
    JobTitle TEXT,
    AvailabilityStatus TEXT NOT NULL,
    ManagerID INTEGER,
    FOREIGN KEY (ManagerID) REFERENCES Employees(EmployeeID)
);
-- Create the Assignments table
CREATE TABLE IF NOT EXISTS Assignments (
    AssignmentID INTEGER PRIMARY KEY,
    ProjectID INTEGER NOT NULL,
    EmployeeID INTEGER NOT NULL,
    AssignedDate TEXT NOT NULL,
    AllocationPercentage NUMERIC NOT NULL,
    AssignmentStatus TEXT NOT NULL,
    FOREIGN KEY (ProjectID) REFERENCES Projects(ProjectID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
    CHECK (AllocationPercentage > 0 AND AllocationPercentage <= 100)
);
-- Create the Tasks table
CREATE TABLE IF NOT EXISTS Tasks (
    TaskID INTEGER PRIMARY KEY,
    ProjectID INTEGER NOT NULL,
    TaskName TEXT NOT NULL,
    Description TEXT,
    AssignedTo INTEGER,
    StartDate TEXT,
    DueDate TEXT,
    Status TEXT NOT NULL,
    CompletionPercentage NUMERIC DEFAULT 0,
    FOREIGN KEY (ProjectID) REFERENCES Projects(ProjectID),
    FOREIGN KEY (AssignedTo) REFERENCES Employees(EmployeeID),
    CHECK (CompletionPercentage >= 0 AND CompletionPercentage <= 100)
);
-- Create the Milestones table
CREATE TABLE IF NOT EXISTS Milestones (
    MilestoneID INTEGER PRIMARY KEY,
    ProjectID INTEGER NOT NULL,
    MilestoneName TEXT NOT NULL,
    Description TEXT,
    DueDate TEXT NOT NULL,
    Status TEXT NOT NULL,
    FOREIGN KEY (ProjectID) REFERENCES Projects(ProjectID)
);
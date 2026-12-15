CREATE DATABASE ServiceHubDB;
GO

CREATE TABLE dbo.Users (
UserId INT IDENTITY(1,1) PRIMARY KEY,
FullName VARCHAR(100) NOT NULL,
Email VARCHAR(150) NOT NULL UNIQUE,
Role VARCHAR(30) NOT NULL CHECK (Role IN ('Employee', 'Technician', 'Admin'))
);

CREATE TABLE dbo.Categories(
CategoryId INT IDENTITY(1,1) PRIMARY KEY,
CategoryName VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE dbo.Tickets (
TicketId INT IDENTITY(1,1) PRIMARY KEY,
Title VARCHAR(100) NOT NULL,
Description VARCHAR(MAX) NOT NULL,
UserId INT NOT NULL,
CategoryId INT NOT NULL,
Priority VARCHAR(20) NOT NULL CHECK (Priority IN ('Low', 'Medium', 'High', 'Critical')),
Status VARCHAR(20) NOT NULL CONSTRAINT DF_Tickets_Status DEFAULT ('Open') CHECK (Status IN ('Open', 'In Progress', 'Resolved', 'Closed')),
CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
CONSTRAINT FK_Tickets_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId),
CONSTRAINT FK_Tickets_Categories FOREIGN KEY (CategoryId) REFERENCES dbo.Categories(CategoryId)
);

SELECT
    name AS ForeignKeyName,
    OBJECT_NAME(parent_object_id) AS TableName,
    OBJECT_NAME(referenced_object_id) AS ReferencedTable
FROM sys.foreign_keys;

INSERT INTO dbo.Users (FullName, Email, Role)
VALUES
('Alex Morgan', 'alex.morgan@example.test', 'Employee'),
('Sam Taylor', 'sam.taylor@example.test', 'Technician'),
('Casey Lee', 'casey.lee@example.test', 'Admin')
;

INSERT INTO dbo.Categories (CategoryName)
VALUES
('Hardware'),
('Software'),
('Network'),
('Account Access')
;

INSERT INTO dbo.Tickets (Title, Description, UserId, CategoryId, Priority)
VALUES
(
'Laptop screen not working',
'The laptop screen remains black when switched on.',
1,
1,
'High'
);

SELECT * FROM dbo.Tickets;

SELECT
Tickets.TicketId,
Tickets.Title,
Users.FullName AS ReportedBy,
Categories.CategoryName,
Tickets.Priority,
Tickets.Status,
Tickets.CreatedAt
FROM dbo.Tickets
INNER JOIN dbo.Users
    ON Tickets.UserId = Users.UserId
INNER JOIN dbo.Categories
    ON Tickets.CategoryId = Categories.CategoryId
;

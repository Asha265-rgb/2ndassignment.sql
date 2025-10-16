-- first presentation
CREATE DATABASE KPCCompany;
USE NaivasSupermarket;
CREATE TABLE Employee(IdNo INT IDENTITY(1,1)PRIMARY KEY,
FirstName VARCHAR (20),
LastName VARCHAR (20),
Department varchar (30),
BankAcccount int,
Salary int
);

 
 INSERT INTO Employee (FirstName, LastName, Department, BankAccount, Salary) VALUES
 ('Shelton','Njuguna','IT',2342, 60000),
 ('Asha', ' Kaifa', 'HR',5433,75000 ),
 ('Mile', 'Isaac', 'Finance', 7456, 65000),
 ('Max', 'Jacob','Safety',6474, 50000),
 ('Victor','Munene','Operational',5645,45000),
 ('Erin','Maina','Security',2344, 40000);

INSERT INTO Employee (firstname, lastname, bankaccount, department, salary)
VALUES ('John', 'Doe', '8765', 'Finance', 75000);

UPDATE Employee
SET salary = 90000, department = 'Accounts'
WHERE firstname = 'asha' AND lastname = 'shelly' ;

DELETE FROM Employee
WHERE firstname = 'james' AND lastname = 'peter';


SELECT * FROM Employee


-- second presentation
CREATE DATABASE KPCCompany;
USE NaivasSupermarket;
CREATE TABLE Employee(IdNo INT IDENTITY(1,1)PRIMARY KEY,
FirstName VARCHAR (20),
LastName VARCHAR (20),
Department varchar (30),
BankAcccount int,
Salary int
);
ALTER TABLE Employee
ADD   BankAccount int;


 
 INSERT INTO Employee (FirstName, LastName, Department, BankAccount, Salary) VALUES
 ('Shelton','Njuguna','IT',2342, 60000),
 ('Asha', ' Kaifa', 'HR',5433,75000 ),
 ('Mile', 'Isaac', 'Finance', 7456, 65000),
 ('Max', 'Jacob','Safety',6474, 50000),
 ('Victor','Munene','Operational',5645,45000),
 ('Erin','Maina','Security',2344, 40000);


SELECT FirstName, LastName, Department, BankAccount, Salary FROM

SELECT firstname, lastname, salary
FROM employee
ORDER BY salary ASC;


 SELECT 
    department,
    COUNT(Department) AS TotalEmployees
FROM Employee
GROUP BY department;


SELECT firstname, lastname, department, salary,
       CASE 
            WHEN salary > 70000 THEN 'High Earner'
            WHEN salary BETWEEN 50000 AND 70000 THEN 'Average Earner'
            ELSE 'Low Earner'
       END AS SalaryLevel
FROM Employee;

SELECT firstname, lastname, department, salary,
          CASE
             WHEN department = 'Finance' THEN 'Handles Money'
             ELSE 'Other Department'
         END AS JobRole
        FROM Employee;

-- third presentation pagination

USE SchoolDB;

CREATE TABLE Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Department NVARCHAR(50)
);

INSERT INTO Employees (FirstName, LastName, Department)
VALUES 
('Asha', 'Gale', 'Finance'),
('Mary', 'Njoroge', 'IT'),
('James', 'Mutua', 'HR'),
('Grace', 'Kamau', 'Finance'),
('Brian', 'Otieno', 'Sales'),
('Faith', 'Muriuki', 'IT'),
('Alex', 'Mwangi', 'Marketing'),
('Sarah', 'Kariuki', 'Sales'),
('David', 'Kimani', 'Finance'),
('Ruth', 'Maina', 'HR');


SELECT TOP 5 EmployeeID, FirstName,
LastName, Department
From Employees
ORDER BY EmployeeID;

SELECT EmployeeID, FirstName, LastName, Department
FROM Employees
ORDER BY EmployeeID
OFFSET 4 ROWS
FETCH NEXT 5 ROWS ONLY;


-- triggers presentation
USE KpcCompany;

SELECT FirstName,LastName,Department,BankAccount, salary FROM Employee

CREATE TABLE Employees (
    EmpID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Department NVARCHAR(50),
    Salary DECIMAL(10,2)
);

CREATE TABLE EmployeeLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    EmpID INT,
    ActionTaken NVARCHAR(50),
    ActionDate DATETIME
);

CREATE TRIGGER trg_AfterInsert_Employee
ON Employees
AFTER INSERT
AS
BEGIN
    INSERT INTO EmployeeLog (EmpID, ActionTaken, ActionDate)
    SELECT EmpID, 'New employee added', GETDATE()
    FROM inserted;
END;


INSERT INTO Employees (FirstName, LastName, Department, Salary)
VALUES ('Mary', 'Achieng', 'Finance', 45000);

SELECT * FROM EmployeeLog;


CREATE TRIGGER trg_AfterUpdate_Employee
ON Employees
AFTER UPDATE
AS
BEGIN
    INSERT INTO EmployeeLog (EmpID, ActionTaken, ActionDate)
    SELECT d.EmpID, 'Employee details updated', GETDATE()
    FROM deleted d;
END;


UPDATE Employees
SET Salary = 50000
WHERE EmpID = 1;

SELECT * FROM EmployeeLog;

CREATE TRIGGER trg_AfterDelete_Employee
ON Employees
AFTER DELETE
AS
BEGIN
    INSERT INTO EmployeeLog (EmpID, ActionTaken, ActionDate)
    SELECT d.EmpID, 'Employee deleted', GETDATE()
    FROM deleted d;
END;

DELETE FROM Employees WHERE EmpID = 1;

SELECT * FROM EmployeeLog;
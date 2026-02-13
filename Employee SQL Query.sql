-- Creation of tblEmployee table
CREATE TABLE tblEmployee
(
EmployeeNumber INT NOT NULL,
EmployeeFirstName VARCHAR(50) NOT NULL,
EmployeeMiddleName VARCHAR(50) NULL,
EmployeeLastName VARCHAR(50) NOT NULL,
EmployeeGovernmentID CHAR(10) NULL,
DateOfBirth DATE NOT NULL
);
ALTER TABLE tblEmployee
ADD Department VARCHAR(15);
ALTER TABLE tblEmployee
ALTER COLUMN Department VARCHAR(20);
ALTER TABLE tblEmployee
ALTER COLUMN Department VARCHAR(19);

SELECT * FROM tblEmployee;

--SELECTing only part of a table – numbers
select * from tblEmployee
where not EmployeeNumber>200

select * from tblEmployee
where EmployeeNumber!=200

select * from tblEmployee
where EmployeeNumber>=200 and EmployeeNumber<=209

select * from tblEmployee
where not (EmployeeNumber>=200 and EmployeeNumber<=209)

-Summarising an ordering data
select * from tblEmployee
where DateOfBirth between '19760101' and '19861231'

select * from tblEmployee
where DateOfBirth >= '19760101' and DateOfBirth < '19870101'

select * from tblEmployee
where year(DateOfBirth) between 1976 and 1986  -- DO NOT USE.

SELECT year(DateOfBirth) as YearOfDateOfBirth, count(*) as NumberBorn
FROM tblEmployee
GROUP BY year(DateOfBirth)

SELECT * FROM tblEmployee
where year(DateOfBirth) = 1965

SELECT year(DateOfBirth) as YearOfDateOfBirth, count(*) as NumberBorn
FROM tblEmployee
WHERE 1=1
GROUP BY year(DateOfBirth)
-- non-deterministic

SELECT year(DateOfBirth) as YearOfDateOfBirth, count(*) as NumberBorn
FROM tblEmployee
WHERE 1=1
GROUP BY year(DateOfBirth)
ORDER BY year(DateOfBirth) DESC
-- deterministic


-- Aggregate functions 

select * from tblEmployee
where EmployeeNumber<200 or EmployeeNumber>209

select * from tblEmployee
where EmployeeNumber between 200 and 209

select * from tblEmployee
where EmployeeNumber not between 200 and 209

select * from tblEmployee
where EmployeeNumber in (200, 204, 208)



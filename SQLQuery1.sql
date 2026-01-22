-- DDL Create table
CREATE TABLE Students (
    StudentId INT PRIMARY KEY,
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK (Age >= 18),
    CourseId INT
);

--DML

INSERT INTO Students VALUES (1, 'rahul@gmail.com', 20, 101);
INSERT INTO Students VALUES (2, 'neha@gmail.com', 22, 102);
INSERT INTO Students VALUES (3, 'amit@gmail.com', 19, 101);
--DQL
SELECT * FROM Students;
--Aggregate Functions
--Sum,Average,length etc;
--total no of students
SELECT COUNT(*) AS TotalStudents FROM Students;
--Average Age
SELECT AVG(Age) AS AverageAge FROM Students;

--SCALAR Functions : Calculating LEN(),ROUND(),GETData()
SELECT StudentId,LEN(Email) as EmailLength,
GETDATE() AS currentDate
FROM Students


SELECT * FROM Students;
--Grouping
SELECT CourseId,Count(*) AS StudentCount 
FROM Students
GROUP BY CourseId;

--Transactions : Commit,rollback and savepoint
BEGIN TRANSACTION;
UPDATE Students
SET Age = Age+1
WHERE CourseId = 101;
COMMIT;

ROLLBACK ; --Above changes are not reflected hence rollbacked to previous consistent state

--savepoint
BEGIN TRANSACTION
UPDATE Students set age = 25 where studentid=2;
SAVE TRANSACTION  s1; 
--all the changes will be saved till this save point hence if we rollback we can to this point in a transaction
UPDATE Students set age = 30 where studentid =1;
rollback transaction s1;
commit;

--Access control Grant and Revoke
GRANT SELECT , INSERT ON Students to User1;--user 1 is allowed to perform these operations 
REVOKE INSERT ON Students FROM USer1; --revoking user 1 to perform insert operations 

--DDL Alter
ALTER Table Students
ADD Phone VARCHAR(50);

SELECT * FROM Students;
--what can we done if dont want to write select command again and again
--creating a function that displays/run select * from table
CREATE FUNCTION dbo.DisplayStudent_Table()
returns TABLE
AS 
RETURN (SELECT StudentId,Email,Age,CourseId FROM Students);

SELECT * from dbo.DisplayStudent_Table();

--foreign key implementation
--parent table
create table Courses(
CourseId int primary key,
coursename varchar(100) not null,
Durationmonths int check(durationmonths>0)
)

insert into courses values(101,'full stack development using .net' , 6);
insert into courses values(102,'data engineering using azure',8);
insert into courses values(103,'cloud and devops' , 5);

select * from courses;
--child class

CREATE TABLE WiproUniversity
(
StudentId int primary key,
Email varchar(100) unique,
age int check(age>=18),
CourseId int,
constraint FK_Students_Courses
Foreign key(courseid)
references Courses(courseid)

);

INSERT INTO WiproUniversity VALUES (1, 'rahul@gmail.com', 20, 101);
INSERT INTO WiproUniversity VALUES (2, 'neha@gmail.com', 22, 102);
INSERT INTO WiproUniversity VALUES (3, 'amit@gmail.com', 19, 101);
INSERT INTO WiproUniversity VALUES (3, 'amit@gmail.com', 19, 105);--it will give error because course is not defined in course table 

select * from WiproUniversity;
drop table WiproUniversity;


CREATE TABLE WiproUniversity
(
StudentId int primary key,
Email varchar(100) unique,
age int check(age>=18),
CourseId int,
constraint FK_Students_Courses
Foreign key(courseid)
references Courses(courseid)
on delete cascade --now we can delete parent column so that child columns will be automatically delete 

);
select * from WiproUniversity;
delete from courses where courseid=101;

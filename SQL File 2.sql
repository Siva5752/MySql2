create database Samples
use Samples
CREATE TABLE Student(
reg_no INT PRIMARY KEY,
name VARCHAR(20) NOT NULL,
departement VARCHAR(40) NOT NULL,
year INT NOT NULL);
INSERT INTO Student(reg_no,name,departement,year) VALUES 
(111,'xxx','computer science',4),
(122,'yyy','AI&DS',3),
(124,'zzz','Information Technology',3),
(130,'abc','Cyber Security',1);
SELECT * FROM Student;
UPDATE  Student
SET name='sdf',
departement='BCA',
year=3 WHERE reg_no =122;

INSERT INTO Student(reg_no,name,departement,year)
VALUES (145,'SDFG','MSC CS',2);
SELECT * FROM Student;

ALTER TABLE Student
ADD phone_num VARCHAR(13);

UPDATE Student
SET phone_num = '987654321' WHERE reg_no = 111;

UPDATE Student
SET phone_num = '7654321342' WHERE reg_no = 122;

UPDATE Student
SET phone_num = '9865233787' WHERE reg_no =124;

UPDATE Student
SET phone_num = '9865233787' WHERE reg_no =130;

SELECT COUNT(*) AS tot_Student FROM Student;
SELECT MAX(year) AS max_yr FROM Student;
SELECT MIN(year) AS min_yr FROM Student;
SELECT AVG(year) AS av_yr FROM Student;
SELECT departement,COUNT(*) AS dept_count FROM Student GROUP BY departement;
SELECT departement,MAX(year) AS max_yr FROM Student
GROUP BY departement;

SELECT * FROM Student
ORDER BY year ASC;

SELECT * FROM Student 
ORDER BY name;

SELECT *  FROM Student
ORDER BY departement DESC;

SELECT UPPER(departement) AS dep_upr FROM Student;
SELECT UPPER(name) AS name_up FROM Student;
SELECT LOWER(name) AS name_up FROM Student;
SELECT LEFT(name,2) AS srt FROM Student;
SELECT name,LENGTH(name) AS name_in FROM Student;
SELECT CONCAT(name,' - ',departement)AS combine
FROM Student;

SELECT name,year<year + 1 AS nx_yr FROM Student;
SELECT reg_no,MOD(reg_no,2) AS odr FROM Student;

ALTER TABLE Student
ADD Date_Detail DATE;

SELECT * FROM Student;

UPDATE Student SET Date_Detail='2021-08-18' WHERE reg_no=111;
UPDATE Student SET Date_Detail='2022-05-03' WHERE reg_no=122;
UPDATE Student SET Date_Detail='2023-06-13' WHERE reg_no=124;
UPDATE Student SET Date_Detail='2024-09-22' WHERE reg_no=130;
UPDATE Student SET Date_Detail='2025-04-01' WHERE reg_no=145;

SELECT CURDATE();
SELECT CURTIME();

SELECT reg_no,name,year(Date_Detail) AS yr FROM Student;
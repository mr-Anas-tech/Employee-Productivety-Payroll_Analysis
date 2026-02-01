-- 1. Employees Table--
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DeptID INT,
    JoinDate DATE,
    Gender VARCHAR(10)
);

SELECT * FROM Employees;

INSERT INTO Employees VALUES
(1, 'Ali', 'Khan', 1, '2020-01-15', 'Male'),
(2, 'Sara', 'Ahmed', 2, '2019-03-10', 'Female'),
(3, 'Usman', 'Iqbal', 1, '2021-07-22', 'Male'),
(4, 'Hina', 'Saeed', 3, '2022-02-05', 'Female'),
(5, 'Bilal', 'Raza', 2, '2020-11-30', 'Male'),
(6, 'Ayesha', 'Khan', 1, '2018-06-18', 'Female'),
(7, 'Faisal', 'Shah', 3, '2021-09-01', 'Male'),
(8, 'Zoya', 'Ali', 2, '2019-12-15', 'Female');



-- 2. Departments Table--
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50),
    Location VARCHAR(50)
);

SELECT * FROM Departments;

INSERT INTO Departments VALUES
(1, 'IT', 'Karachi'),
(2, 'Finance', 'Lahore'),
(3, 'HR', 'Islamabad');

-- 3. Salaries Table--

CREATE TABLE Salaries (
    SalaryID INT PRIMARY KEY,
    EmployeeID INT,
    Salary DECIMAL(10,2),
    FromDate DATE,
    ToDate DATE,
    FOREIGN KEY(EmployeeID) REFERENCES Employees(EmployeeID)
);

SELECT * FROM Salaries;

INSERT INTO Salaries VALUES
(1, 1, 60000, '2020-01-15', '2021-01-14'),
(2, 1, 65000, '2021-01-15', '2022-01-14'),
(3, 2, 70000, '2019-03-10', '2020-03-09'),
(4, 2, 75000, '2020-03-10', '2021-03-09'),
(5, 3, 50000, '2021-07-22', '2022-07-21'),
(6, 4, 55000, '2022-02-05', '2023-02-04'),
(7, 5, 72000, '2020-11-30', '2021-11-29'),
(8, 6, 80000, '2018-06-18', '2019-06-17');



-- 4. Projects Table--
CREATE TABLE Projects (
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(50),
    EmployeeID INT,
    ContributionPercent DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE,
    FOREIGN KEY(EmployeeID) REFERENCES Employees(EmployeeID)
);

SELECT * FROM Projects;

INSERT INTO Projects VALUES
(1, 'Website Revamp', 1, 50.0, '2021-02-01', '2021-06-30'),
(2, 'App Development', 3, 100.0, '2021-08-01', '2022-02-28'),
(3, 'Audit 2020', 2, 80.0, '2020-05-01', '2020-10-31'),
(4, 'Recruitment Drive', 4, 100.0, '2022-03-01', '2022-06-30'),
(5, 'Budget Planning', 5, 60.0, '2021-01-01', '2021-03-31');



-- 5. Attendance Table--
CREATE TABLE Attendance (
    AttendanceID INT PRIMARY KEY,
    EmployeeID INT,
    Month VARCHAR(20),
    Year INT,
    DaysPresent INT,
    DaysAbsent INT,
    FOREIGN KEY(EmployeeID) REFERENCES Employees(EmployeeID)
);


SELECT * FROM  Attendance;


INSERT INTO Attendance VALUES
(1, 1, 'January', 2021, 20, 1),
(2, 1, 'February', 2021, 18, 2),
(3, 2, 'January', 2021, 22, 0),
(4, 3, 'July', 2021, 21, 1),
(5, 4, 'February', 2022, 19, 2),
(6, 5, 'November', 2021, 20, 0);



SELECT * FROM Employees;


SELECT * FROM Departments;


SELECT * FROM Salaries;

SELECT * FROM Projects;

SELECT * FROM Attendance;


--Show all Employee from Employees table.
Select * from employees;

--Show all employee who belong to department 1.
Select e.firstname,e.lastname, d.deptid from 
                                            Employees As e join Departments As d
			ON e.deptid=d.deptid
          where d.deptid=1;
--Show all employees who joined after 2020-01-01.
Select employeeid, firstname, lastname,joindate
                                from Employees where
  joindate>'2020-01-01';	

--Show female Employees.
Select firstname,lastname , gender
                        from Employees
	Where 	gender='Female'	;	

--Show employees with salary greater then 60000.
Select e.firstname,e.lastname,s.salary from
                                         Employees AS e 
										           join Salaries AS s
			ON e.Employeeid=s.Employeeid
where salary>60000;			
--Show employees in IT or Finance department.
Select e.firstname,e.lastname ,d.deptname from Employees AS e 
        Join Departments as d
		                    ON e.deptid=d.deptid
Where d.deptname IN ('IT' , 'Finance');		

--Show employees who joined after 2020 and have salary greater then 50000.
Select e.firstname,e.lastname,e.joindate ,s.salary
                     From Employees AS e Join Salaries AS s
ON e.employeeid=s.employeeid
                            WHERE Extract(YEAR from e.joindate)>2020 and s.salary>50000;

--count total employee--
SELECT count(*) as total_Employee FROM employees;
--Find min and max salary in salaries table--
Select min(salary) as MIN_salary ,MAX(salary) AS MIX_salary from salaries;
--Show total salary of all Employees--
Select  sum(salary) as total_salary from salaries;
--SHOW AVERAGE SALARY OF DEPRTMENT--
SELECT AVG(salary) AS avg_salary from Salaries;
--COUNT EMPLOYEES PER DEPARTMENT;
SELECT d.deptname,count(e.employeeid) AS employee_count from Employees As e
                          JOIN departments As d
		ON e.deptid=d.deptid
		                   GROUP BY(d.deptname);
--FIND avg salary per department--
select AVG(s.salary) AS AVG_salary ,d.deptname from salaries as s
                        JOIN Employees AS e 
ON s.employeeid=e.employeeid join Departments as d
          on e.deptid=d.deptid
GROUP by d.deptname;

--Find departments with Average salary>60000--
SELECT d.deptname,AVG(s.salary) as ANG_SALARY 
                                     from  Employees as e join Salaries as s
		ON e.employeeid=s.employeeid JOIN Departments AS d
		on e.deptid=d.deptid 
		group by d.deptname 
		                         having AVG(s.SALARY>60000;

--show all employee order by first_name	--
Select * from employees order by firstname;
--Show employees ordered by joindate descending--
Select * from employees 
                    order by joindate desc;
--show top 3 higest paid employees--
SELECT e.employeeid, e.firstname,e.lastname ,s.salary
                        FROM employees AS e JOIN salaries as s
						on e.employeeid=s.employeeid
						order by s.salary desc 
						Limit 3;
--Show employees with lowest salary first--
SELECT * FROM (
    SELECT 
        e.employeeid, 
        e.firstname, 
        e.lastname, 
        s.salary,
        DENSE_RANK() OVER(ORDER BY s.salary ASC) as RNK_salary
    FROM employees AS e 
    JOIN Salaries AS s ON e.employeeid = s.employeeid
) AS SUBQUERY_ALIAS
WHERE RNK_salary <= 1;
--Show top 2 employees per dept with higest salary--
SELECT employeeid, firstname, lastname, deptname, salary
FROM (
    SELECT e.employeeid, e.firstname, e.lastname, d.deptname, s.salary,
           ROW_NUMBER() OVER (PARTITION BY d.deptname ORDER BY s.salary DESC) AS rn
    FROM Employees e
    JOIN Salaries s ON e.employeeid = s.employeeid
    JOIN Departments d ON e.deptid = d.deptid
) t
WHERE rn <= 2;

--Show Employeeid,Firstname,Deptname--
SELECT e.Employeeid,e.firstname,d.deptname 
                            FROM Employees AS e
							JOIN Departments AS d
				ON e.deptid=d.deptid;		
--Show Employeeid,Firstname,Salary--
SELECT  e.employeeid,e.firstname,s.salary FROM
                            Employees AS e
					JOIN 	Salaries As s
					ON e.employeeid=s.employeeid;
--Show employees and projectname--		
SELECT  e.employeeid,e.firstname,e.lastname,p.projectname
                          FROM Employees AS e INNER JOIN
						       Projects AS p
							ON e.employeeid=p.employeeid;
--Show Employeeid,Firstname,Deptname,salary--
SELECT e.employeeid,e.firstname,d.deptname,s.salary
                         FROM Employees As e
						 JOIN Departments AS d
					ON e.deptid=d.deptid
					JOIN Salaries AS s
					ON e.employeeid=s.employeeid;

--Show Employees in IT Department With Salary >60000--
SELECT e.firstname,e.lastname ,d.deptname,s.salary
          FROM Employees AS e 
		JOIN  Departments As d
		ON e.deptid=d.deptid
		JOIN Salaries AS s
		ON e.employeeid=s.employeeid
		WHERE d.deptname='IT' AND s.salary>60000;
		
--Show employees With projects Contribution> 50%-- 
Select e.employeeid,e.firstname,e.lastname,p.projectname,p.contributionpercent
                                  FROM Employees AS e
								  JOIN projects AS p
								ON e.employeeid=p.employeeid
			WHERE p.contributionpercent>50;		

--Show employee and projects where contribution>50% and salary>60000--
SELECT e.firstname,e.lastname ,s.salary,p.projectname,p.contributionpercent,s.salary
          FROM Employees AS e 
		JOIN Projects As p
		ON e.employeeid=p.employeeid
	    JOIN Salaries AS s
		ON e.employeeid=s.employeeid
		WHERE p.contributionpercent>50 AND s.salary>60000;
--Show All employees with departments--
SELECT e.employeeid,e.firstname,e.lastname,d.deptname
                     FROM Employees AS e
			LEFT JOIN Departments AS d
			ON e.deptID=d.deptID;
--Show all projects with Employees--
SELECT p.projectid,p.projectname,p.contributionpercent,
                                                      e.firstname,e.lastname
													  FROM Projects AS p
											Left join Employees AS e
						ON p.employeeid=e.employeeid;

--Show Employees without projects--
SELECT e.firstname,e.lastname
                         FROM Employees AS e
				Left join Projects AS p
				on e.employeeid=p.employeeid
WHERE p.projectid IS NULL;
--Show employees with no salary record--
SELECT e.firstname,e.lastname, s.salary
               FROM Employees AS e
			   left join Salaries AS s
			   ON e.employeeid=s.employeeid
			   WHERE s.salary IS NULL;
---	Show Employees in Finance or IT departments include those without projects--
SELECT e.firstname,e.lastname,d.deptname,p.projectname
                                FROM Employees AS e
						LEFT JOIN Departments AS d
						ON e.deptid=d.deptid
					    LEFT JOIN Projects AS p
						ON p.employeeid=e.employeeid
	WHERE d.deptname IN('IT' , 'Finance');	

--Show employees with Null in any project--
SELECT e.firstname,e.lastname,p.projectname
              FROM Employees AS e
			  LEFT JOIN Projects AS p
			  ON e.employeeid=p.employeeid
			  WHERE p.projectid IS NULL ;

--Show all employees with salary info, but include employees even if salary record is missing--
SELECT e.firstname,e.lastname,s.salary
           FROM Employees AS e
		   LEFT JOIN Salaries AS s
		   ON e.employeeid=s.employeeid;

--SHOW Emplopyee Name and gender--
SELECT firstname,lastname,gender from Employees;

--Show employee name and "Senoir" if Joined before 2020 Else "Junior"--
SELECT firstname,lastname,
   CASE
       WHEN joindate <'2020-01-01' then 'Senior'
	   ELSE 'Junior' END AS Employee_status
	   FROM Employees;
--Show Salary >60000 AS HIGH Else Low--
SELECT salary,
     CASE 
	 When salary > 60000 then 'HIGH'
	 Else 'LOW' End As Salary_status
	 FROM Salaries;
--Show employee department name	--
SELECT e.firstname,e.lastname,d.deptname FROM 
      Employees  AS e
	  JOIN Departments AS d
	ON e.deptid=d.deptid; 
--Show Salary category:<50000 low ,50000-70000 =medium,>70000 high--SELECT salary,
SELECT salary,
   CASE 
	   WHEN salary <50000 THEN 'LOW'
	   WHEN salary BETWEEN 50000 AND 60000 THEN 'MEDIUM'
	   WHEN salary >70000 THEN 'HIGH''HIGH'
	    ELSE  'Uncategorized'
	    END AS SALARY_Category
FROM Salaries;	
--Show project Contribution :80%  Excellent ,50-80=Good,<50 low--
SELECT  contributionpercent,
               CASE 
			   WHEN contributionpercent>80 Then 'Excellent' 
			   WHEN contributionpercent Between 50 And 80 Then 'GOOD'
			   ELSE 'low' 
			   END AS project_contributionpercent
			                FROM Projects;
--Show Employees with salary category + join date category in one Query--							
SELECT e.firstname,e.lastname,e.joindate,s.salary,
            CASE 
			    WHEN s.salary < 50000 THEN 'Low'
				When s.salary <= 70000 THEN 'Medium'
				ElSE 'HIGH' End As SALARY_CATAGORY,
			CASE
			    WHEN e.joindate<'2020-01-01' THEN 'Senior'
				ELSE 'Junior' END AS join_category
			FROM 
			    Employees AS e
			JOIN 
			    Salaries AS s
			ON
			   e.employeeid=s.employeeid;

-- SHOW Employees with salay>60000--
SELECT e.firstname,e.lastname,s.salary
  FROM  Employees As e 
  JOIN Salaries AS s
  ON e.employeeid=s.employeeid
  WHERE  s.salary IN (SELECT s.salary FROM Salaries WHERE s.salary>60000);
				
--SHOW employees in departments with Max salary--
SELECT e.firstname,e.lastname,s.salary,d.deptname
                    FROM Employees AS e
				JOIN Salaries AS s
				ON e.employeeid=s.employeeid
				JOIN Departments AS d
				ON e.deptid=d.deptid
		WHERE s.salary	IN (SELECT  MAX(salary ) FROM Salaries group by d.deptid);

--Show employees in IT department--
SELECT e.firstname,e.lastname,d.deptname
                        FROM Employees AS e
					JOIN Departments AS d
					ON e.deptid=d.deptid
	WHERE d.deptname IN(SELECT d.deptname FROM departments WHERE d.deptname='IT' );		
-- Show Employees with Attendence 	in Junuary--
SELECT e.firstname,e.lastname,a.month
              FROM Employees As e
	          JOIN Attendance  AS a
			  ON e.employeeid=a.employeeid
    Where a.month IN ( SELECT a.month FROM Attendance where
                                                   a.month= 'January');			 
--Show Employees whose Salary > average Salary--
SELECT e.firstname,e.lastname, s.salary From 
                                       Employees As e
								JOIN   Salaries As s
								ON     e.employeeid=s.employeeid
WHERE s.salary >(SELECT AVG(salary) FROM Salaries);

--Show emplyees whose project Contibution is maximum--
SELECT e.firstname,e.lastname,p.projectname,p.contributionpercent
                        FROM Employees AS e
						JOIN Projects AS p
						ON e.employeeid=p.employeeid
WHERE p.contributionpercent IN (SELECT MAX(contributionpercent) FROM Projects  LIMIT 1);
--SHOW employees whose Salary >average salary in their deprtments--
SELECT e.firstname,e.lastname,s.salary,d.deptname
                                        FROM Employees AS e
										JOIN Departments AS d
										ON e.deptid=d.deptid
										JOIN Salaries AS s
										ON e.employeeid=s.employeeid
Where s.salary > (SELECT AVG(s2.salary) FROM SALARIES AS s2 JOIN Employees as e2 ON s2.employeeid=e2.employeeid
JOIN Departments AS d2 ON e2.deptid=d.deptid
   WHERE e2.deptid=d2.deptid);
---Show full Name--
SELECT CONCAT(firstname,' ',lastname) AS Full_name FROM Employees;


--Show First 3 letter of FirstName--
SELECT SUBSTRING(firstname, 1, 3) AS shortname FROM Employees ;


--Show length of Lastname--
SELECT Length(lastname) from employees;


--Show join month of Employees--
SELECT EXTRACT (month from joindate) as Month From Employees;


--Show employees Joind after 2020 with year of joined--
SELECT  joindate ,Extract (year from joindate) As JOIN_Year from Employees
WHERE Extract (year from joindate) >'2020';


--Show employees Whose firstname Start with A--
Select firstname from Employees
WHERE firstname LIKE 'A%' ;


--SHOW Employees joined in last 2 years with Full name And Department--
SELECT CONCAT(e.firstname,' ',e.lastname) AS FULL_NAME, e.joindate,d.deptname
                                             FROM Employees AS e
											 JOIN Departments AS d
											 ON e.deptid=d.deptid
WHERE e.joindate >= CURRENT_DATE - INTERVAL '5 years';
 


--Show All Employees Names From Employees table--
SELECT  firstname,lastname From Employees


--Show all project name from priojects table---
Select projectname from projects;
                    

--Combine emoployees and project in one Colomn--
SELECT CONCAT(firstname,' ',lastname) As full_name from Employees
UNION 
SELECT projectname FROM Projects;


--COMBINE Employees And project in one column using Union all--
SELECT CONCAT(firstname,' ',lastname) As full_name from Employees
UNION ALL
SELECT projectname FROM Projects;

--SHOW employees name and project names in one list ,Remone Duplicate--
SELECT CONCAT(firstname,' ',lastname) As full_name from Employees
UNION 
SELECT projectname FROM Projects;

--Show employees joined before 2021 or worked on project starting after 2021-- 
SELECT CONCAT(firstname,' ',lastname) As full_name  from Employees
WHERE joindate< '2021-01-01'
UNION All
SELECT projectname FROM Projects
WHERE startdate> '2021-01-01' ;

--Show employees who either have salary>60000 or contribution >50% to project--
SELECT e.firstname,e.lastname FROM Employees AS e
                              JOIN Salaries AS s
							  on e.employeeid=s.employeeid
WHERE s.salary>60000
                      UNION 
SELECT e.firstname,e.lastname FROM Employees AS e
						      JOIN Projects AS p
							  ON e.employeeid=p.employeeid
WHERE contributionpercent>50;	

--Show Employees With ROW number by join date--
SELECT firstname,lastname,joindate ,
   ROW_NUMBER() OVER (Order by joindate ASC) AS emp_serial
   FROM employees;

--SHOW EMPLOYEE WIRH RANK BY SALARY__
SELECT e.firstname,e.lastname,s.salary,
                   RANK() over(order BY s.salary DESC) AS Salary_Rank
				   FROM Employees AS e
				   JOIN Salaries AS s
				   ON e.employeeid=s.employeeid;


--SELECT e.firstname,e.lastname,s.salary--
SELECT e.firstname,e.lastname,s.salary,
                   DENSE_RANK() over(order BY s.salary DESC) AS Salary_Rank
				   FROM Employees AS e
				   JOIN Salaries AS s
				   ON e.employeeid=s.employeeid;

--SHOW rank of employees in each department by salary--	
SELECT e.firstname,e.lastname,s.salary,d.deptid,d.deptname,
                      RANK() over (PARTITION BY d.deptid order by s.salary) Dpt_Salary_rank
					  from Employees AS e
					  JOIN Salaries  AS s
					ON e.employeeid=s.employeeid
					JOIN Departments AS d
					ON e.deptid=d.deptid;

--SHOW TOP 2 employees per departments by salary--
WITH RankedEmployee AS (
                         SELECT e.firstname,e.lastname,s.salary,d.deptname,
						 Dense_rank() over (Partition by d.deptname ORDER BY s.salary DESC  ) AS rnk_DS
						 FROM Employees AS e
						 JOIN Departments AS d
						 ON e.deptid=d.deptid
						 JOIN Salaries AS s
						 ON e.employeeid=s.employeeid
						 )
 SELECT firstname,lastname,salary,deptname FROM RankedEmployee
                               WHERE rnk_DS <= 2;


				   
                              
							
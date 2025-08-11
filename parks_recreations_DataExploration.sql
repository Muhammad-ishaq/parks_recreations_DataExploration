/* MYSQL SERIES */
#--SELECT STATEMENT--# -- 
select * FROM employee_salary;
select first_name,age, 
age + 10 AS 'ADDITIONAL AGE'
from employee_demographics;
#PEMDAS

-- GROUP BY -- USE TO GROUP THE SAME values IN ROWS
-- [HAS TO BE ON AGGREGATE FUNC -- MIN(),MAX(),AVG(),SUM()]

select  avg(AGE), GENDER from employee_demographics
group by GENDER;

select * FROM employee_salary;
select occupation,SUM(SALARY) FROM employee_salary group by occupation;
select occupation,MAX(SALARY),MIN(salary) FROM employee_salary group by occupation;

-- ORDER BY-- [TO SORT IN ASC/DESC ORDER]

select * FROM employee_demographics ORDER BY AGE;
select * FROM employee_demographics ORDER BY GENDER,AGE ; -- ORDER OF THE COLUMN WE PUT IN THE ORDER BY CLAUSE IS 
-- VERY IMPORTANT,

-- HAVING VS WHERE--
-- WHERE CLAUSE CAN NOT BE USED WITH GROUB BY. SO WE USE HAVING WITH GROUP BY

select gender,avg(AGE) FROM employee_demographics 
WHERE avg(AGE)>40
GROUP BY GENDER ;
-- WHEN WE ARE SLECTING GENDER AND PERFORMING AGGREGATE FUNC ON AVG(AGE), AVG(AGE) IS OCCURE ONLY AFTER THE
-- GROUP BY , WHICH IS ACTUALLY GROUPING THE ROWS TOGETHER, SO WE ARE TRYING TO FILTER ON THE BASE A COLUMN 
-- WHICH HAS NOT BEEN CREATED YET , BECAUSE GROUP BY HAS NOT HAPPENED YET
-- CORRECT WAY BELOW

select gender,avg(AGE) FROM employee_demographics 
GROUP BY GENDER 
HAVING avg(AGE)>40;
-- SO TO FILTER ON THE AGGREGATED FUNC COLUMN, WE USE HAVING CLAUSE AFTER GROUP BY

-- LIMIT & ALIASING
select * FROM employee_salary;
select * FROM employee_salary limit 3;
select * FROM employee_salary ORDER BY salary limit 4
;
select  OCCUPATION AS OCCU, avg(SALARY) AS SAL FROM employee_salary
WHERE occupation LIKE '%MANAGER%'
 group by OCCUPATION;
 select  OCCUPATION , avg(SALARY)  FROM employee_salary
WHERE occupation LIKE '%MANAGER%'  -- FILTER AT THE ROW LEVEL
 group by OCCUPATION 
 having avg(salary) > 60000        -- FILTER AT AGGREGATE FUNC LEVEL
;


-- JOINS-- 
select * FROM employee_demographics
INNER JOIN employee_salary
	ON employee_demographics.employee_id=employee_salary.employee_id;
 
 SELECT employee_demographics.first_name, employee_demographics.age ,employee_salary.OCCUPATION
 FROM employee_demographics inner join employee_salary ON employee_demographics.employee_id=employee_salary.employee_id;
 
 -- OUTER JOIN-- 
 -- LEFT JOIN => TAKE EVERYTHING FROM LEFT TABLE AND MATCHES WITH RIGHT TABLE,
 -- RIGHT JOIN => TAKE EVERYTHING FROM RIGHT TABLE AND MATCHES WITH LEFT TABLE
 
select * FROM employee_demographics
LEFT JOIN employee_salary
	ON employee_demographics.employee_id=employee_salary.employee_id;

 select * FROM employee_demographics
RIGHT JOIN employee_salary
	ON employee_demographics.employee_id=employee_salary.employee_id;

 -- SELF JOIN
 -- TABLE JOIN WITH ITSELF
 select * FROM employee_salary;

SELECT 
    *
FROM
    employee_salary AS EMP1
        JOIN
    employee_salary AS EMP2 ON (EMP1.employee_id) + 4 = EMP2.employee_id;

SELECT 
    EMP1.employee_id AS SANTA_ID, EMP1.first_name AS SANTA_FIRSTNAME,EMP1.last_name AS SANTA_lastname
       , EMP2.employee_id , EMP2.first_name ,EMP2.last_name 
FROM
    employee_salary AS EMP1
        JOIN
    employee_salary AS EMP2 ON (EMP1.employee_id) + EMP2.dept_id = EMP2.employee_id;
    
    -- JOINING MULTIPLE TABLES
     select* FROM parks_departments;
     
    select * FROM employee_demographics
INNER JOIN employee_salary
	ON employee_demographics.employee_id=employee_salary.employee_id
    inner join parks_departments ON employee_salary.dept_id=parks_departments.department_id;
    
    -- UNION --> it allows you to combine multiple rows together. we use union to combine multiple select
   --  statement.. should take similar type of data when using union join
    
    select first_name,last_name from employee_demographics
    union distinct
    select first_name,last_name from employee_salary;
    
    select first_name,last_name from employee_demographics
    union all
    select first_name,last_name from employee_salary;
    -- use case union
    select first_name,last_name, 'Old man' as label
    from employee_demographics 
    where age > 50 and gender= 'male'
    union 
    select first_name,last_name, 'Old lady' as label
    from employee_demographics 
    where age > 45 and gender='female'
    union
    select first_name,last_name, 'exp' as label
    from employee_salary
    where salary > 65000
    order by first_name,last_name;
    
    -- STRING FUNCTION --> TO FIND THE LENGTH OF CHARACTERS
    select FIRST_NAME,length(FIRST_NAME)
FROM employee_demographics 
order by 2;    
    select FIRST_NAME, left(FIRST_NAME, 4)
    FROM employee_demographics;
      select FIRST_NAME, RIGHT(FIRST_NAME, 2)
    FROM employee_demographics;
    -- SUBSTRING
    select FIRST_NAME, substring(FIRST_NAME,4,4) FROM employee_demographics;
        select FIRST_NAME,birth_date, 
        substring(birth_date,6,2) AS 'BIRTH MONTH',
        substring(FIRST_NAME,4,4) AS 'O/P' FROM employee_demographics;
select FIRST_NAME, substring(BIRTH_DATE,6,2) AS 'BIRTH MONTH'FROM employee_demographics;
    select last_name, RIGHT(BIRTH_DATE, 5) AS 'DATE OF BIRTH'FROM employee_demographics; -- substring(BIRTH_DATE,6,2) AS 'BIRTH MONTH'
    -- LOCATE
    select FIRST_NAME , locate('N',FIRST_NAME ) FROM employee_demographics; 
-- CONCAT --> COMBINING TWO COLUMNS INTO ONE COLUMN
select FIRST_NAME, LAST_NAME, 
CONCAT(FIRST_NAME,' ',LAST_NAME) AS 'FULL NAME'
FROM employee_demographics;
    
 -- case statement
 select * from employee_salary;
 -- case1
 select first_name, salary,
 case 
 when salary<35000 then 'okay paid'
 when salary between 35000 and 90000 then 'highly paid'
 end as pay_bracket
  from employee_salary;
 -- case2   
-- salary<50000 --> 5% bonus
	-- 	>50000 --> 6% bonus
select first_name, salary , occupation,
case
when salary=50000 then 'no raise'
when salary<50000 then salary+(salary*0.05)
when salary>50000 then salary+(salary*0.06)
when dept_id=6 then salary+(salary*0.10)
End as yearly_bonus
from employee_salary;
 
 -- Subqueries
 -- selecting emps with dept id=1
 -- first lets try to do using join then we will do it using subqueries
 select * from employee_salary;
  select employee_demographics.first_name,employee_demographics.age,employee_salary.dept_id from employee_demographics
  join employee_salary on employee_demographics.employee_id=employee_salary.employee_id
  where dept_id=1;
  
  select first_name,employee_id from employee_demographics
  where employee_id in (
  select employee_id from employee_salary
  where dept_id=1
  );
  
 select first_name,salary,avg(salary) from employee_salary
 group by salary,first_name ; -- we dont want this result, so the correct way is below
 
 SELECT 
    first_name,
    salary,
    (SELECT 
            AVG(salary)
        FROM
            employee_salary) AS 'com_sal'
FROM
    employee_salary;
 
   -- WINDOW FUNCTION >> it is a powerful, works some like a group by, in group by it roles everything common in a single row
   -- but in window function it doesnot do it when grouping, it allows to look at the partition and each keeps their unique
   -- row in the o/p 
    select gender,avg(salary) from employee_demographics
    join employee_salary on employee_demographics.employee_id=employee_salary.employee_id
    group by gender;
    -- now using window function
    select gender,avg(salary) over(partition by gender) as avg_sal
     from employee_demographics
    join employee_salary on employee_demographics.employee_id=employee_salary.employee_id;
    
    select employee_demographics.first_name,gender,avg(salary) over(partition by gender) as avg_sal
     from employee_demographics
    join employee_salary on employee_demographics.employee_id=employee_salary.employee_id;
    -- so window function is only on salary column and is completely independent of the other columns, its o/p is not effected by the other columns
    select employee_demographics.first_name,gender,avg(salary) 
    over(partition by gender order by employee_demographics.employee_id ) as avg_sal
     from employee_demographics
    join employee_salary on employee_demographics.employee_id=employee_salary.employee_id;
 
 --  total roll_up using window func
   select employee_demographics.first_name,gender,salary,sum(salary) 
    over(partition by gender order by employee_demographics.employee_id ) as Rolling_total
     from employee_demographics
    join employee_salary on employee_demographics.employee_id=employee_salary.employee_id;
  
  -- Row number >> gives a row number to the individual row, (i) using window func on gender
   select employee_demographics.first_name,gender,salary,
    Row_number() over( partition by gender)
     from employee_demographics
    join employee_salary on employee_demographics.employee_id=employee_salary.employee_id;
   
   -- Row number (ii)  using window func on gender & ranking based on salary
   select employee_demographics.employee_id,employee_demographics.first_name,gender,salary,
    Row_number() over( partition by gender order by salary desc) as row_num,
        Rank() over( partition by gender order by salary desc) as rank_num
from employee_demographics
    join employee_salary on employee_demographics.employee_id=employee_salary.employee_id;
   -- Dense rank
   select employee_demographics.employee_id,employee_demographics.first_name,gender,salary,
    Row_number() over( partition by gender order by salary desc) as row_num,
	Rank() over( partition by gender order by salary desc) as rank_num, -- in rank the next num is not numerically but positionly with row num
	Dense_rank() over(partition by gender order by salary desc) as dense_rank_num -- in dense rank next number willbe numerically not positionly 
from employee_demographics
    join employee_salary on employee_demographics.employee_id=employee_salary.employee_id;
   
   -- Common Table Expressions CTE'S >> ITS AN ESSENTIALTOO TO BREAKDOWN THE COPLEX QUERRIES INTO A SIMPLIFIED FORM TO MAKE IT MORE useful,
   -- READABLE, BETTER ALTERNATIVE TO SUB QUERRY, USE TO PERFORM THE SAME OPERATION MULTIPLE TIMES
   
    select GENDER, avg(SALARY), max(SALARY), min(SALARY),count(SALARY) FROM employee_demographics
    join employee_salary ON employee_demographics.employee_id=employee_salary.employee_id
    group by gender;
    -- SO LETS PUT CTE ON ABOVE QUERRY
    
   WITH CTE_EXP AS(
   select GENDER, avg(SALARY) AS AVG_SAL, max(SALARY)AS MAX_SAL , min(SALARY)AS MIN_SAL,count(SALARY)AS COUNT_SAL FROM employee_demographics
    join employee_salary ON employee_demographics.employee_id=employee_salary.employee_id
    group by gender
    )
    select * FROM CTE_EXP; -- GIVING SAME RESULT
    
    WITH CTE_EXP AS(
   select GENDER, avg(SALARY) AS AVG_SAL, max(SALARY)AS MAX_SAL , min(SALARY)AS MIN_SAL,count(SALARY)AS COUNT_SAL FROM employee_demographics
    join employee_salary ON employee_demographics.employee_id=employee_salary.employee_id
    group by gender
    )
    select avg(AVG_SAL) FROM CTE_EXP; 
    -- AVG OF AVG_SAL COLUMN, SO SUCH THNGS ARE EASILY POSSIBLE USING CTE, BUT VERY COMPLEX TODO USING SUBQUERRY
    -- >> MULTIPLE CTE'S
    
    WITH CTE_EXP1 AS(
   select EMPLOYEE_ID, GENDER, BIRTH_DATE FROM employee_demographics
   WHERE birth_date> '1985-01-01'),
     CTE_EXP2 AS(
   select * FROM employee_salary
   WHERE salary>= '50000')
    select * FROM 
    CTE_EXP1 JOIN CTE_EXP2 ON CTE_EXP1.EMPLOYEE_ID=CTE_EXP2.EMPLOYEE_ID;
    
    -- TEMPORARY TABLES >>    FOR STORING INTERMEDIATE RESULTS DURING QUERRY EXECUTION AND WILL BE DELETED AUTOMATICALLY AFTER 
    -- THE SESSION OR A TRANSACTION IS OVER. MANIPULATE THE DATA BEFORE INSERTING INTO A PERMANENT TABLE

drop table if exists TEMP_TABLE;
 create temporary table TEMP_TABLE(
 FIRST_NAME varchar(50),
 LAST_NAME varchar(50),
 FAV_MOVIE varchar(100)
 );
 select * FROM TEMP_TABLE;
 insert INTO TEMP_TABLE
-- ('ALEX','FREB','TRANFORMER'),
VALUES	('MICH','GREG','NINJA'),
	('TOBY','ZORO','TWO TOWER'),
	('MICHI','YUH','DIE HARD');
    select * FROM TEMP_TABLE;
 SELECT distinct LAST_NAME FROM TEMP_TABLE;
 
 -- 2ND WAY TO CREATE TEMP_TABL
 
 select * FROM employee_salary;
 
 create temporary table SAL_50K
 select * FROM employee_salary
 WHERE salary=50000;
 
 select * FROM SAL_50K; -- TEMP_TABLE WORKS ONLY UNTIL THE SESSION REMAINS, WHEN THE SESSION IS CLOSED TEMP TABLE WILL BE AUTO-deleted 
 -- USE IN STORED PROCEDURES AND FOR MORE ADVANCE CALC, 
    
 -- STORED PROCEDURES >> COLLECTION OF SQL STATEMENT WHICH is stored IN DBMS AS A SINGLE UNIT TO PERFORM A SPECIFIC TASK,IT CAN BE 
 -- INVOKED BY USER, APPLICATION OR A STORE PROCEDURE, FOR REPETATIVE DB TASKS.
 -- EX-1
  create procedure SAL()
  select * FROM employee_salary
  WHERE salary<=50000;
  CALL SAL();
  -- EX-2
  DELIMITER $$
  CREATE PROCEDURE SAL_PRO1()
    BEGIN
    SELECT * FROM EMPLOYEE_SALARY
    WHERE SALARY>=20000;
      SELECT * FROM EMPLOYEE_SALARY
    WHERE SALARY<=50000;
    END $$
    DELIMITER ;
    CALL SAL_PRO1;
     
     -- PARAMETERS
     SELECT * FROM EMPLOYEE_SALARY;
     
     DELIMITER $$
     CREATE PROCEDURE PROC_PARAM(employee_id INT)
     BEGIN
     SELECT SALARY,LAST_NAME FROM EMPLOYEE_SALARY
     WHERE employee_id=employee_id;
     END $$
     DELIMITER ;
    CALL PROC_PARAM(6);
    
    DELIMITER $$
    CREATE PROCEDURE WITH_PARAM(EMPLOYEE_ID INT)
    BEGIN 
    SELECT SALARY,FIRST_NAME FROM EMPLOYEE_SALARY
    WHERE EMPLOYEE_ID = EMPLOYEE_ID;
    
    END $$
    DELIMITER ;
    CALL WITH_PARAM(2);
   
   -- TRIGGERS & EVENTS
    -- TRIGGERS  >>  A BLOCK OF SQL CODE THAT EXECUTES AUTOMATICALLY WHEN CERTAIN ACTION HAPPENS IN A SPECIFIC TABLE
    -- USE CASE >> WHEN SOMEONE IS ADDED IN THE SALARY_TABLE ,THE DEMOGRA_TABLE WILL BE AUTO-UPDATED 
    
    SELECT * FROM employee_demographics;
    
    DELIMITER $$
     CREATE TRIGGER NEW_EMP_INSERT
     AFTER INSERT ON EMPLOYEE_SALARY
     FOR EACH ROW
     BEGIN 
     INSERT INTO EMPLOYEE_DEMOGRAPHICS(EMPLOYEE_ID,FIRST_NAME,LAST_NAME)
     VALUES(NEW.EMPLOYEE_ID,NEW.FIRST_NAME,NEW.LAST_NAME);
     -- VALUES(15,'JOSH','MOU');
     END $$
    DELIMITER ;

INSERT INTO EMPLOYEE_SALARY(EMPLOYEE_ID, FIRST_NAME, LAST_NAME, OCCUPATION, SALARY, DEPT_ID)
    VALUES(13, 'JOSH', 'MOU', 'DIRECTOR',79000, NULL);
   
   INSERT INTO EMPLOYEE_SALARY(EMPLOYEE_ID, FIRST_NAME, LAST_NAME, OCCUPATION, SALARY, DEPT_ID)
VALUES(17, 'ALEX', 'FRED', 'SR.DIRECTOR',90000, NULL);
 SELECT * FROM employee_salary;
 SELECT * FROM employee_demographics;
 -- EVENTS >> IT OCCURS ON SOMETHING SCHEDULED, LIKE EVERYDAY OR ONCE A WEEK OR MONTHLY OT YEARLY
 
 -- EXMPL-1 -->> DEL A PERSON WHEN AGE>=60
 select * FROM employee_demographics;
 DELIMITER $$
 CREATE EVENT DELETE_RETIREE
 ON schedule every 1 day
 DO
 BEGIN 
 select first_name,last_name FROM employee_salary
 WHERE AGE>=60;
 
 END $$ 
 DELIMITER ;

 show variables LIKE 'EVENT%';
 
 
 -- 1ST PROJECT >>--DATA EXPLORATION
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
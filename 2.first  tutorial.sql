-- BEGINNER SQL TUTORIAL 
SELECT *
FROM parks_and_recreation.employee_demographics;

SELECT first_name,
last_name, birth_date, age,
age+10
FROM parks_and_recreation.employee_demographics;
# PEMDAS


SELECT DISTINCT first_name, gender
FROM parks_and_recreation.employee_demographics;

-- WHERE CLAUSE
SELECT *
FROM employee_salary
WHERE first_name = 'Leslie'
; 

SELECT *
FROM employee_salary
WHERE salary >= 50000;

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE gender != 'Female'
;
SELECT *
FROM parks_and_recreation.employee_demographics
WHERE birth_date > '1985-01-01'
;
-- AND OR NOT -- Logical Operators (REMEMBER BODMAS)
 SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'
AND gender = 'male'
;
 SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'
OR gender = 'male'
;
-- LIKE STATEMENT (% AND _)
-- THE LIKE STATEMENT IS USED TO IDENTIFY SEQUENCE
-- % STANDS FOR ANYTHING. FOR 1 E.G JER%(MEANING ANYTHING STARTING WITH JER)\ 2E.G %er%(MEANING ANYTHING BEFORE OR AFTER WITH er in their name)
-- _(underscore) represents number of character . 1 E.G A__(MEANING WORD STARTING WITH AN "A" AND HAS TWO CHARACTERS AFTER IT)
 SELECT *
 FROM employee_demographics
 WHERE first_name LIKE 'Jer%'
 ;
SELECT *
 FROM employee_demographics
 WHERE first_name LIKE 'a__%'
 ;
 
-- GROUP BY 
SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age)
FROM employee_demographics
GROUP BY gender
;

SELECT occupation, salary
FROM employee_salary
GROUP BY occupation, salary
;

-- ORDER BY (ASC,DESC)
SELECT *
FROM employee_demographics
ORDER BY gender, age DESC; 

-- Having vs Where (HAVING ONLY WORKS AFTER THE GROUP BY HAS RAN WHEREAS WHERE WORKS BEFORE THE GROUP BY RUNS)
SELECT gender, AVG(40)
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40
;
SELECT gender, AVG(salary)
FROM employee_demographics
WHERE occupation LIKE '%manager%'
GROUP BY occupation
HAVING AVG(salary) > 75000
;

-- Limit & Aliasing
SELECT gender, AVG(age) AS avg_age
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40;
;

SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

-- INNER Joins
SELECT dem.employee_id, age, occupation
FROM employee_demographics AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
 ;
 
-- OUTER JOINS
SELECT *
FROM employee_demographics AS dem
RIGHT JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
 ;
 -- SELF JOIN
 SELECT emp1.employee_id AS emp_santa,
emp1.first_name AS first_name_santa,
emp1.last_name AS last_name_santa,
emp2.employee_id AS emp_name,
emp2.first_name AS first_name_emp,
emp2.last_name AS last_name_emp
FROM employee_salary AS emp1
JOIN employee_salary AS emp2
	ON emp1.employee_id + 1 = emp2.employee_id
 ;
 
 -- JOINING MULTIPLE TABLES TOGETHER
SELECT *
FROM employee_demographics AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
INNER JOIN parks_departments AS pd
	ON sal.dept_id = pd.department_id
 ; 
 
SELECT *
FROM parks_departments;

-- Unions (IT WOULD REMOVE ALL DUPLICATES) but UNION ALL (SHOWS ALL WITHOUT REMOVING ANY DUPLICATE)
SELECT first_name, last_name
FROM employee_demographics
UNION 
SELECT first_name, last_name
FROM employee_salary
;
-- UNION ALL
SELECT first_name, last_name
FROM employee_demographics
UNION ALL
SELECT first_name, last_name
FROM employee_salary 
;
SELECT first_name, last_name, 'Old Man' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Male'
UNION
SELECT first_name, last_name, 'Old Lady' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Female'
UNION
SELECT first_name, last_name, 'Highly Paid Employee' AS Label
FROM employee_salary
WHERE salary > 70000
ORDER BY first_name, last_name
;
-- STRING Functions
SELECT length('SKYFALL');

SELECT first_name, LENGTH(first_name)
FROM employee_demographics
ORDER BY 2;

SELECT first_name, UPPER(first_name)
FROM employee_demographics;
SELECT LOWER('SKY');

-- TRIM(you can do LTRIM(LEFT TRIM) OR RTRIM(RIGHT TRIM) SIMPLE ) 
SELECT TRIM('        SKY     ');

-- FIRST 4 CHARACTERS /SUBSTRING
SELECT first_name, LEFT(first_name, 4),
substring(first_name,3,2),
birth_date,
substring(birth_date,9,2)
FROM employee_demographics
;
-- REPLACE AND LOCATE 
SELECT first_name, REPLACE(first_name, 'a', 'z')
FROM employee_demographics;

SELECT LOCATE('x','Alexander');

SELECT first_name, locate('r', first_name)
FROM employee_demographics;
-- CONCAT
SELECT first_name, last_name,
CONCAT(first_name,' ',last_name) AS full_name
FROM employee_demographics; 

-- Case Statements
SELECT first_name,
last_name,
age,
CASE 
	WHEN age<=30 THEN 'Young'
    WHEN age BETWEEN 31 and 50 THEN 'Old'
    WHEN age>= 50 THEN "Very Old"
END AS age_bracket
FROM employee_demographics;

-- Pay Increase and Bonus
-- < 50000 = 5%
-- > 50000 = 7%
-- Finance = 10% bonus

SELECT first_name, last_name, salary,
CASE
	WHEN salary < 50000 THEN salary + (1.05)
    WHEN salary > 50000 THEN salary + (1.07)
END AS new_salary,
CASE
	WHEN dept_id = 6 THEN salary * .10
END AS Bonus
FROM employee_salary;

-- Subqueries
SELECT * 
FROM employee_demographics
WHERE employee_id IN  
				(SELECT employee_id
                FROM employee_salary
                WHERE dept_id = 1);
                
SELECT first_name, salary, 
(SELECT AVG(salary)
FROM employee_salary)
FROM employee_salary
;

SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age) 
FROM employee_demographics
GROUP BY gender
;

SELECT AVG(max_age)
FROM 
(SELECT gender, 
AVG(age) AS avg_age, 
MAX(age) AS max_age,
MIN(age) AS min_age, 
COUNT(age) AS count_age
FROM employee_demographics
GROUP BY gender) AS Agg_table
;

-- WINDOW FUNCTIONS
SELECT gender, AVG(salary) AS avg_salary
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender;

SELECT dem.first_name,dem.last_name, gender, AVG(salary) OVER(PARTITION BY gender)  -- this is calc the average of all males and average of all females salry while showing each row)
FROM employee_demographics dem
 JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id;
    
    
SELECT dem.employee_id, dem.first_name,dem.last_name, gender, salary,
SUM(salary) OVER(PARTITION BY gender ORDER BY dem.employee_id) AS Rolling_Total 
FROM employee_demographics dem
 JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id;
    
    
SELECT dem.employee_id, dem.first_name,dem.last_name, gender, salary,
ROW_NUMBER() OVER(ORDER BY salary DESC) AS row_num,
RANK() OVER(ORDER BY salary DESC) AS rank_num,
DENSE_RANK() OVER(ORDER BY salary DESC) AS dense_rank_num
FROM employee_demographics dem
 JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id;
    
-- ADVANCED SQL TUTOTIAL
-- CTEs 
WITH CTE_Example AS
(
SELECT gender, AVG(salary) as avg_sal, MAX(salary) as max_sal, MIN(salary) as min_sal, COUNT(salary) as count_sal
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
)
SELECT AVG(avg_sal)
FROM CTE_Example
;

WITH CTE_Example AS
(
SELECT employee_id, gender, birth_date
FROM employee_demographics
WHERE birth_date > '1985-01-01'
),
CTE_Example2 AS
(
SELECT employee_id, salary
FROM employee_salary
WHERE salary > 50000
)
SELECT *
FROM CTE_Example
JOIN CTE_Example2
	ON CTE_Example.employee_id = CTE_Example2.employee_id;

-- Temporary Tables
CREATE TEMPORARY TABLE temp_table 
(first_name varchar(50),
last_name varchar(50),
favorite_movie varchar(100)
);

SELECT *
FROM temp_table;

SELECT *
FROM employee_salary;

CREATE TEMPORARY TABLE salary_over_50k
SELECT *
FROM employee_salary
WHERE salary >= 50000;

SELECT *
FROM salary_over_50k;


-- Stored Procedures (THIS ALLOWS YOU STORE DATABASE IN THE SYSTEM)
SELECT *
FROM employee_salary
WHERE salary >= 50000
;

CREATE PROCEDURE large_salaries()
SELECT *
FROM employee_salary
WHERE salary >= 50000;
CALL large_salaries();


DELIMITER $$  -- DELIMITER IS AN ADVANCE METHOD OF STORED PROCEDURE. 
CREATE PROCEDURE large_salaries2()
BEGIN
	SELECT *
    FROM employee_salary
    WHERE salary >= 50000;
    SELECT *
    FROM employee_salary
    WHERE salary >= 10000;
END $$
DELIMITER ;
CALL large_salaries2();

-- PARAMETER
DELIMITER $$
CREATE PROCEDURE large_salaries3(empl_id INT)
BEGIN
	SELECT salary
    FROM employee_salary
    WHERE employee_id = empl_id
    ;
END $$
DELIMITER ;
CALL large_salaries3(1);

-- TRIGGERS AND EVENTS
SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

DELIMITER $$
CREATE TRIGGER employee_insert
	AFTER INSERT ON employee_salary
    FOR EACH ROW
BEGIN
	INSERT INTO employee_demographics (employee_id, first_name, last_name)
    VALUES (NEW.employee_id, NEW.first_name, NEW.last_name);
END $$
DELIMITER ;

INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES(13, 'Jean-Ralphio','Savita', 'Entertainment 720 CEO', 1000000, NULL);

-- EVENTS

SELECT *
FROM employee_demographics;

DELIMITER $$
CREATE EVENT delete_retirees
ON SCHEDULE EVERY 30 SECOND
DO
BEGIN
	DELETE
    FROM employee_demographics
    WHERE age >= 60;
END $$
DELIMITER ;
 



-- DATA CLEANING -----------------------------------------------------------------------
SELECT *
FROM layoffs;

-- 1. REMOVE DUPLICATES IF ANY 
-- 2. standardize the data
-- 3. NULL VALUES OR BLANK VALUES
-- 4. REMOVE ANY COLUMNS

-- to prevent making mistakes on original data, we create a copy and call it lauoffs_staging 
CREATE TABLE layoffs_staging
LIKE layoffs;


INSERT layoffs_staging
SELECT *
FROM layoffs;


-- To delete the duplictae 
WITH duplicate_cte AS
(
SELECT *,
ROW_NUMBER() OVER( 
PARTITION BY company, industry, total_laid_off, percentage_laid_off,country, location,stage, funds_raised_millions, `date`) AS row_num
FROM layoffs_staging
)
DELETE
FROM duplicate_cte
WHERE row_num > 1;


-- we create a 2nd table  because duplicate_cte does not allow deleting 
CREATE TABLE `layoffs_staging2` (
	`company` text,
	`location` text,
	`industry` text,
    `total_laid_off` int DEFAULT NULL,
	`percentage_laid_off` text,
    `date` text,
    `stage` text,
    `country` text,
    `funds_raised_millions` int DEFAULT NULL,
    `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SELECT *
FROM layoffs_staging2
WHERE row_num > 1;

INSERT INTO layoffs_staging2
SELECT *,
ROW_NUMBER() OVER( 
PARTITION BY company, industry, total_laid_off, percentage_laid_off,country, location,stage, funds_raised_millions, `date`) AS row_num
FROM layoffs_staging;

DELETE
FROM layoffs_staging2
WHERE row_num > 1
LIMIT 100000;

SELECT *
FROM layoffs_staging2;


-- Standardizing Dats
SELECT company, TRIM(company) -- to handle the spaces in the code 
FROM layoffs_staging2;

UPDATE layoffs_staging2
SET company = TRIM(company);

SELECT DISTINCT industry
FROM layoffs_staging2
ORDER BY 1;
-- in order to prevent multiple industries in these case crypto, we set up the distinct and then update
SELECT DISTINCT industry
FROM layoffs_staging2;

UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

-- Trailing is for any string or word at the end e.g "UNITED STATES." what is trailing is "."
SELECT DISTINCT country, TRIM(TRAILING '.' FROM country)
FROM layoffs_staging2
ORDER BY 1;

UPDATE layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States%';


-- converting string to date
SELECT `date`
FROM layoffs_staging2;

UPDATE layoffs_staging2
SET `date` = str_to_date(`date`, '%m/%d/%Y'); -- Y must be capital while m and d must be small  


-- to change the data type of a column, in this case we are changing from text to date
ALTER TABLE layoffs_staging2 -- NEVER DO THIS ON ORIGINAL TABLE ONLY ON COPY
MODIFY COLUMN `date` DATE;

-- handling null 
SELECT *
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = '';

SELECT *
FROM layoffs_staging2
WHERE industry IS NULL
OR industry = '';



SELECT *
FROM layoffs_staging2
WHERE company = 'Airbnb';

SELECT t1.industry, t2.industry
FROM layoffs_staging2 t1
JOIN layoffs_staging2 t2
	ON t1.company = t2.company
WHERE t1.industry IS NULL
AND t2.industry IS NOT NULL;


UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2
	ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE (t1.industry IS NULL OR t1.industry = '')
AND t2.industry IS NOT NULL;


-- TO DELETE THE ROWS WHERE TOTAL LAID OFF IS BLANK OR PERCENTAGE LAID OFF IS BLANK
SELECT *
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

DELETE
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

 -- TO DROP A COLUMN 
 SELECT *
 FROM layoffs_staging2;
 
ALTER TABLE layoffs_staging2
DROP COLUMN row_num;



-- EXPLORATORY DATA ANALYSIS -------------------------------------------------------------------------------------------------------------
SELECT *
FROM layoffs_staging2;

SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM layoffs_staging2;

SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY total_laid_off DESC;

SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;

SELECT MIN(`date`), MAX(`date`)
FROM layoffs_staging2;

SELECT country, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY country
ORDER BY 1 DESC;

SELECT YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY 1 DESC;



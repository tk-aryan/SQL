-- SELECT And FROM Clause
USE MyDatabase;

SELECT *
FROM customers;

/*
Multi
Line
Comment
*/

SELECT *
FROM orders;

-- Select specific columns
SELECT
	first_name,
	country,
	score
FROM customers;

-- Select specific rows (using WHERE)
SELECT *
FROM customers
WHERE score != 0;

SELECT *
FROM customers
WHERE country = 'Germany';

-- ORDER BY Clause
SELECT *
FROM customers
ORDER BY score ASC;

-- Nested Sorting
SELECT *
FROM customers
ORDER BY 
	country ASC,
	score ASC;

SELECT
	country,
	SUM(score) AS score,
	COUNT(id) AS count
FROM customers
GROUP BY country
ORDER BY score;

SELECT
	country,
	SUM(score) AS totalscore
FROM customers
WHERE score > 400
GROUP BY country
HAVING SUM(score) > 800;

SELECT
	country,
	AVG(score) AS average
FROM customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 430;

-- Select uniques
SELECT DISTINCT
	country
FROM customers;

-- Limit your data
SELECT TOP 3
*
FROM customers;

SELECT TOP 3
	first_name
FROM customers
ORDER BY score DESC;

SELECT TOP 2
	*
FROM customers
ORDER BY score ASC;

SELECT
	*
FROM orders;

SELECT TOP 2
	*
FROM orders
ORDER BY order_date DESC;

-- Creating New Table (DDL)
CREATE TABLE persons (
	id INT NOT NULL,
	person_name VARCHAR(50) NOT NULL,
	birth_date DATE,
	phone VARCHAR(15) NOT NULL,
	CONSTRAINT pk_persons PRIMARY KEY (id)
);


-- Alter Table
ALTER TABLE persons
	ADD email VARCHAR(50) NOT NULL;

ALTER TABLE persons
	ADD phone VARCHAR(10) NOT NULL;

-- If you want to insert column in between or in the beginning, it cannot be done. Table has to de dropped and remade.

-- Removing a column
ALTER TABLE persons
DROP COLUMN phone;

-- Delete a Table
DROP TABLE persons

-- Inserting values into a table
INSERT into customers (id, first_name, country, score)
VALUES 
	(6, 'Aryan', 'India', NULL),
	(7, 'Sam', NULL, 100);

SELECT * FROM customers;

UPDATE customers
SET
	score = 0
WHERE id = 6;

UPDATE customers
SET
	country = 'Australia',
	score = 5
WHERE id = 7;

UPDATE customers
SET
	score = 1000
WHERE score = 0

DELETE FROM customers
WHERE id = 7;


SELECT * FROM customers;

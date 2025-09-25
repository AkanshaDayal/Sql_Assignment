USE mavenmovies;

-- Part A — SQL Basics (Q1–Q10)

-- Q1. Q1. Create a table named employees with the following fields and constraints.
CREATE TABLE employees (
    emp_id INT PRIMARY KEY NOT NULL,
    emp_name VARCHAR(200) NOT NULL,
    age INT CHECK (age >= 18),
    email VARCHAR(200) UNIQUE,
    salary DECIMAL(10,2) DEFAULT 30000.00
);

-- Explanation: Create employees table with emp_id as primary key, emp_name required, age restricted by CHECK, email unique, salary default.
-- Mock Output:
-- | emp_id | emp_name  | age | email             | salary   |
-- | 1      | John Doe  | 25  | john@example.com  | 30000.00 |

-- Q2.  Explain the purpose of constraints in SQL.

-- Explanation: Constraints enforce rules: PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, CHECK, DEFAULT to ensure data integrity.

-- Q3.  Differentiate between NOT NULL and Primary Key constraints.

-- Explanation: NOT NULL prevents NULLs in a column. PRIMARY KEY implies NOT NULL and UNIQUE and uniquely identifies rows.

-- Q4.  Write queries to add and remove constraints.
-- Add UNIQUE constraint on email
ALTER TABLE employees ADD CONSTRAINT unique_email UNIQUE (email);

-- Remove UNIQUE constraint (MySQL): drop the index created for the unique constraint
ALTER TABLE employees DROP INDEX unique_email;

-- Explanation: Shows how to add and drop constraints (MySQL behavior: UNIQUE creates an index; DROP INDEX removes it).

-- Q5.  What are the possible consequences of violating constraints?

-- Explanation: Violating constraints raises errors (NULL into NOT NULL, duplicate PK, FK violation). The DBMS rejects the operation to keep integrity.
-- Mock Output:
-- | Error Code | Message                          |
-- | 1048       | Column 'emp_name' cannot be null |
-- | 1062       | Duplicate entry for PRIMARY KEY  |
-- | 1452       | Cannot add or update child row   |

-- Q6. Alter the products table to make product_id as the Primary Key and set a default value of 50 for price.
ALTER TABLE products ADD PRIMARY KEY (product_id);
ALTER TABLE products MODIFY price DECIMAL(10,2) DEFAULT 50.00;

-- Explanation: Adds primary key on product_id and sets default price to 50 (clean data first if duplicates or NULLs exist).
-- Mock Output:
-- | product_id | product_name | price |
-- | 101        | Laptop       | 50.00 |

-- Q7.  Perform an INNER JOIN on students and classes tables.
SELECT s.student_name, c.class_name
FROM students s
INNER JOIN classes c ON s.class_id = c.class_id;

-- Explanation: Inner join returns students that have matching class_id in classes table.
-- Mock Output:
-- | student_name | class_name |
-- | Alice        | Science    |
-- | Bob          | Math       |

-- Q8.  Show order_id, customer_name, product_name. Ensure all products are listed even if not ordered.
SELECT p.product_id, p.product_name, o.order_id, cu.customer_name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN orders o ON oi.order_id = o.order_id
LEFT JOIN customers cu ON o.customer_id = cu.customer_id;

-- Explanation: LEFT JOIN from products ensures all products appear; orders and customers may be NULL for un-ordered products.
-- Mock Output:
-- | product_id | product_name | order_id | customer_name |
-- | 101        | Laptop       | 2001     | John Doe      |
-- | 102        | Phone        | NULL     | NULL          |

-- Q9.  Write a query to find the total sales amount for each product.
SELECT p.product_id, p.product_name, SUM(oi.quantity * oi.unit_price) AS total_sales
FROM products p
INNER JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;

-- Explanation: Aggregates revenue per product. Use LEFT JOIN + COALESCE to include zero-sales products.
-- Mock Output:
-- | product_id | product_name | total_sales |
-- | 101        | Laptop       | 1500.00     |

-- Q10. List all orders with customer names and quantities.
SELECT o.order_id, cu.customer_name, oi.quantity
FROM orders o
INNER JOIN customers cu ON o.customer_id = cu.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id;

-- Explanation: Joins orders with customers and order_items to show quantities per order.
-- Mock Output:
-- | order_id | customer_name | quantity |
-- | 2001     | John Doe       | 2        |

-- Part B — SQL Commands (Q1–Q23)

-- Q1.  Identify the primary keys and foreign keys in Maven Movies DB and explain differences.
-- (Theory answer below)

-- Explanation: Primary keys uniquely identify rows (actor.actor_id, film.film_id...). Foreign keys reference primary keys across tables to enforce referential integrity (e.g., film_actor.actor_id -> actor.actor_id).
-- Mock Output:
-- | Table | Primary Key | Example FK |
-- | actor | actor_id | - |

-- Q2. Q2. List all details of actors.
SELECT * FROM actor;

-- Explanation: Returns every column & row from actor table.
-- Mock Output:
-- | actor_id | first_name | last_name |
-- | 1 | PENELOPE | GUINESS |

-- Q3. Q3. List all customer information.
SELECT * FROM customer;

-- Explanation: Returns all customer details.
-- Mock Output:
-- | customer_id | first_name | last_name | email |

-- Q4. Q4. List different countries.
SELECT DISTINCT country FROM country;

-- Explanation: Shows unique country names.
-- Mock Output:
-- | country |
-- | Afghanistan |

-- Q5. Q5. Display all active customers.
SELECT * FROM customer WHERE active = 1;

-- Explanation: Filters active customers.
-- Mock Output:
-- | customer_id | first_name | active |
-- | 5 | JOHN | 1 |

-- Q6. Q6. List of all rental IDs for customer with ID 1.
SELECT rental_id FROM rental WHERE customer_id = 1;

-- Explanation: Returns rental IDs for that customer.
-- Mock Output:
-- | rental_id |
-- | 1 |
-- | 5 |

-- Q7. Q7. Display films whose rental_duration > 5.
SELECT * FROM film WHERE rental_duration > 5;

-- Explanation: Films with rental_duration greater than 5.
-- Mock Output:
-- | film_id | title | rental_duration |
-- | 10 | Some Movie | 7 |

-- Q8. Q8. Count films with replacement_cost > 15 and < 20.
SELECT COUNT(*) FROM film WHERE replacement_cost > 15 AND replacement_cost < 20;

-- Explanation: Count of films in that replacement cost range.
-- Mock Output:
-- | COUNT(*) |
-- | 12 |

-- Q9. Q9. Count of unique first names of actors.
SELECT COUNT(DISTINCT first_name) FROM actor;

-- Explanation: Counts distinct first names.
-- Mock Output:
-- | COUNT(DISTINCT first_name) |
-- | 95 |

-- Q10. Q10. First 10 records from customer.
SELECT * FROM customer ORDER BY customer_id LIMIT 10;

-- Explanation: First 10 customers ordered by id.
-- Mock Output:
-- | customer_id | first_name | last_name |
-- | 1 | MARY | SMITH |

-- Q11. First 3 records whose first name starts with 'b'.
SELECT * FROM customer WHERE first_name LIKE 'b%' ORDER BY customer_id LIMIT 3;

-- Explanation: MySQL LIKE is case-sensitive by default depending on collation; use LOWER() for case-insensitive.
-- Mock Output:
-- | customer_id | first_name |
-- | 12 | BRIAN |

-- Q12.  Names of first 5 movies rated 'G'.
SELECT title FROM film WHERE rating = 'G' ORDER BY film_id LIMIT 5;

-- Explanation: First 5 films with rating G.
-- Mock Output:
-- | title |
-- | Academy Dinosaur |

-- Q13.  Customers whose first name starts with 'a'.
SELECT * FROM customer WHERE first_name LIKE 'a%';

-- Explanation: Matches names starting with 'a'.
-- Mock Output:
-- | customer_id | first_name |
-- | 20 | AMY |

-- Q14. Customers whose first name ends with 'a'.
SELECT * FROM customer WHERE first_name LIKE '%a';

-- Explanation: Matches names ending with 'a'.
--  Output:
-- | customer_id | first_name |
-- | 34 | SARA |

-- Q15. First 4 cities that start and end with 'a'.
SELECT city FROM city WHERE city LIKE 'a%' AND city LIKE '%a' LIMIT 4;

-- Explanation: Cities that both start and end with 'a'.
--  Output:
-- | city |
-- | Accra |

-- Q16.  Customers whose first name contain 'NI' (case-insensitive).
SELECT * FROM customer WHERE UPPER(first_name) LIKE '%NI%';

-- Explanation: Uses UPPER() to perform case-insensitive matching for 'NI'.
--  Output:
-- | customer_id | first_name |
-- | 45 | NIKITA |

-- Q17.  Customers with 'r' in second position of first name.
SELECT * FROM customer WHERE first_name LIKE '_r%';

-- Explanation: Underscore matches a single character; second char = 'r'.
--  Output:
-- | customer_id | first_name |
-- | 78 | ARUN |

-- Q18.  Customers whose first name starts with 'a' and length >= 5.
SELECT * FROM customer WHERE first_name LIKE 'a%' AND CHAR_LENGTH(first_name) >= 5;

-- Explanation: Filters names starting with 'a' and at least 5 characters long.
--  Output:
-- | customer_id | first_name |
-- | 90 | AMBER |

-- Q19.  Customers whose first name starts with 'a' and ends with 'o'.
SELECT * FROM customer WHERE first_name LIKE 'a%o';

-- Explanation: Starts with a and ends with o.
--  Output:
-- | customer_id | first_name |
-- | 101 | ALDO |

-- Q20.  Films with rating PG or PG-13 using IN.
SELECT * FROM film WHERE rating IN ('PG','PG-13');

-- Explanation: Selects films having rating PG or PG-13.
--  Output:
-- | film_id | title | rating |
-- | 5 | Movie A | PG |

-- Q21.  Films with length between 50 and 100.
SELECT * FROM film WHERE length BETWEEN 50 AND 100;

-- Explanation: Films whose length is inclusively between 50 and 100 minutes.
--  Output:
-- | film_id | title | length |
-- | 7 | Movie B | 90 |

-- Q22.  Top 50 actors using LIMIT.
SELECT * FROM actor ORDER BY actor_id LIMIT 50;

-- Explanation: Returns first 50 actors by actor_id.
--  Output:
-- | actor_id | first_name | last_name |
-- | 1 | PENELOPE | GUINESS |

-- Q23. Distinct film ids from inventory.
SELECT DISTINCT film_id FROM inventory;

-- Explanation: Gets unique film ids present in inventory.
--  Output:
-- | film_id |
-- | 1 |
-- | 2 |

-- Part C — Functions, GROUP BY, Joins, Window, CTEs

-- Q1.  Total number of rentals in rental table.
SELECT COUNT(*) AS total_rentals FROM rental;

-- Explanation: Counts all rentals.
--  Output:
-- | total_rentals |
-- | 16044 |

-- Q2.  Average rental_duration from film table.
SELECT AVG(rental_duration) AS avg_rental_duration FROM film;

-- Explanation: Average rental duration value from film.
--  Output:
-- | avg_rental_duration |
-- | 3.67 |

-- Q3.  First and last name uppercase.
SELECT UPPER(first_name) AS first_name_u, UPPER(last_name) AS last_name_u FROM customer;

-- Explanation: Returns names in uppercase.
--  Output:
-- | first_name_u | last_name_u |
-- | MARY | SMITH |

-- Q4. Extract month from rental_date alongside rental_id.
SELECT rental_id, MONTH(rental_date) AS rent_month FROM rental;

-- Explanation: Extracts month number from rental_date.
--  Output:
-- | rental_id | rent_month |
-- | 1 | 6 |

-- Q5.  Count of rentals per customer.
SELECT customer_id, COUNT(*) AS rentals_count FROM rental GROUP BY customer_id;

-- Explanation: Counts rentals grouped per customer.
--  Output:
-- | customer_id | rentals_count |
-- | 1 | 23 |

-- Q6.  Total revenue by store from payment.amount.
SELECT store_id, SUM(amount) AS total_revenue FROM payment GROUP BY store_id;

-- Explanation: Sums payments per store.
--  Output:
-- | store_id | total_revenue |
-- | 1 | 12345.67 |

-- Q7.  Rentals per category.
SELECT c.category_id, c.name AS category_name, COUNT(*) AS rentals_count
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN film f ON fc.film_id = f.film_id
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY c.category_id, c.name;

-- Explanation: Counts the number of rentals per category by joining category->film_category->film->inventory->rental.
--  Output:
-- | category_id | name | rentals |
-- | 1 | Action | 2345 |

-- Q8.  Average rental rate by language.
SELECT l.language_id, l.name AS language_name, AVG(f.rental_rate) AS avg_rate
FROM language l
JOIN film f ON f.language_id = l.language_id
GROUP BY l.language_id, l.name;

-- Explanation: Computes avg rental_rate grouped by language.
--  Output:
-- | language_id | language_name | avg_rate |
-- | 1 | English | 2.99 |

-- Q9.  Title and customer who rented it.
SELECT f.title, c.first_name, c.last_name
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN customer c ON r.customer_id = c.customer_id;

-- Explanation: Lists film titles together with the customers who rented them.
--  Output:
-- | title | first_name | last_name |
-- | Academy Dinosaur | MARY | SMITH |

-- Q10.  Actors in 'Gone with the Wind'.
SELECT a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
WHERE f.title = 'Gone with the Wind';

-- Explanation: Finds actors who acted in the specified film.
--  Output:
-- | first_name | last_name |
-- | VIVIEN | LEIGH |

-- Q11.  Customer names with total spent.
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS customer_name, COALESCE(SUM(p.amount),0) AS total_spent
FROM customer c
LEFT JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, customer_name;

-- Explanation: Shows total payments per customer; includes customers with zero payments.
--  Output:
-- | customer_id | customer_name | total_spent |
-- | 1 | MARY SMITH | 123.45 |

-- Q12.  Titles rented by customers in 'London'.
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS customer_name, f.title
FROM customer c
JOIN address a ON c.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE ci.city = 'London'
GROUP BY c.customer_id, customer_name, f.title;

-- Explanation: Lists film titles rented by customers who live in London.
--  Output:
-- | customer_id | customer_name | title |
-- | 12 | JOHN DOE | Movie X |

-- Q13.  Top 5 rented movies.
SELECT f.title, COUNT(*) AS times_rented
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.title
ORDER BY times_rented DESC
LIMIT 5;

-- Explanation: Top 5 films by rental count.
--  Output:
-- | title | times_rented |
-- | Movie A | 540 |

-- Q14.  Customers who rented from both stores 1 and 2.
SELECT customer_id
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
GROUP BY customer_id
HAVING SUM(CASE WHEN i.store_id = 1 THEN 1 ELSE 0 END) > 0
   AND SUM(CASE WHEN i.store_id = 2 THEN 1 ELSE 0 END) > 0;

-- Explanation: Finds customers who have rentals in both store_id 1 and 2.
--  Output:
-- | customer_id |
-- | 34 |

-- Part D — Normalization & CTEs

-- Q1. D1. 1NF: Identify a table violating 1NF and normalize it.
-- Violation example: customer_phones(customer_id, phones) where phones = '123,456'
-- Normalized:
CREATE TABLE customer_phone (customer_id INT, phone VARCHAR(50));
INSERT INTO customer_phone (customer_id, phone) VALUES (1, '1234567890');

-- Explanation: 1NF requires atomic values. Splitting comma-separated phones into one phone per row makes it 1NF.
-- Output:
-- | customer_id | phone |
-- | 1 | 1234567890 |

-- Q2. D2. 2NF: How to check and normalize a table to 2NF.
-- 
-- Explanation: For tables with composite PKs, remove partial dependencies: move attributes that depend on part of the key into separate tables so non-key attributes fully depend on the PK.


-- Q3. D3. 3NF: Identify and fix transitive dependencies.
-- Example: address has city and country names; if city -> country then country transitively depends on address
-- Normalize by creating country and city tables and referencing city_id in address:
CREATE TABLE country (country_id INT PRIMARY KEY, country VARCHAR(50));
CREATE TABLE city (city_id INT PRIMARY KEY, city VARCHAR(50), country_id INT);
ALTER TABLE address ADD COLUMN city_id INT;

-- Explanation: Removes transitive dependency by splitting city and country into separate tables.


-- Q4. D4. Normalization process: Guide to normalize an orders-like table up to 2NF.

-- Explanation: Steps: remove repeating groups (1NF), remove partial dependencies (2NF) by splitting product data into products table and keeping order_items for line items.

-- Q5. D5. CTE: Distinct actor names and their film counts.
WITH actor_counts AS (
  SELECT a.actor_id, CONCAT(a.first_name,' ',a.last_name) AS actor_name, COUNT(fa.film_id) AS films_count
  FROM actor a
  JOIN film_actor fa ON a.actor_id = fa.actor_id
  GROUP BY a.actor_id, actor_name
)
SELECT actor_name, films_count FROM actor_counts ORDER BY films_count DESC;

-- Explanation: CTE computes number of films per actor and orders by count.
--  Output:
-- | actor_name | films_count |
-- | PENNY GUINESS | 45 |

-- Q6. D6. CTE with Joins: Film + language + rental_rate.
WITH film_lang AS (
  SELECT f.film_id, f.title, l.name AS language_name, f.rental_rate
  FROM film f
  JOIN language l ON f.language_id = l.language_id
)
SELECT * FROM film_lang;

-- Explanation: Shows film metadata combined with language and rental rate.
-- Mock Output:
-- | film_id | title | language_name | rental_rate |
-- | 1 | Academy Dinosaur | English | 0.99 |

-- Q7. D7. CTE for aggregation: Total revenue per customer.
WITH cust_revenue AS (
  SELECT customer_id, SUM(amount) AS total_spent
  FROM payment
  GROUP BY customer_id
)
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS customer_name, COALESCE(cr.total_spent,0) AS total_spent
FROM customer c
LEFT JOIN cust_revenue cr ON c.customer_id = cr.customer_id
ORDER BY total_spent DESC;

-- Explanation: Uses CTE to compute total payments per customer and joins to customer table for names.
--  Output:
-- | customer_id | customer_name | total_spent |
-- | 1 | MARY SMITH | 123.45 |

-- Q8. D8. CTE + Window: Rank films by rental_duration.
WITH film_dur AS (
  SELECT film_id, title, rental_duration FROM film
)
SELECT film_id, title, rental_duration,
  RANK() OVER (ORDER BY rental_duration DESC) AS dur_rank
FROM film_dur;

-- Explanation: Uses window RANK to rank films by rental_duration.
--  Output:
-- | film_id | title | rental_duration | dur_rank |
-- | 7 | Movie B | 12 | 1 |

-- Q9. D9. CTE + Filtering: Customers with >2 rentals.
WITH frequent_customers AS (
  SELECT customer_id, COUNT(*) AS rentals FROM rental GROUP BY customer_id HAVING COUNT(*) > 2
)
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS customer_name, fc.rentals
FROM frequent_customers fc
JOIN customer c ON fc.customer_id = c.customer_id;

-- Explanation: Finds customers with more than two rentals using a CTE and joins for names.
--  Output:
-- | customer_id | customer_name | rentals |
-- | 1 | MARY SMITH | 5 |

-- Q10. D10. Recursive CTE: Staff reporting chain.
WITH RECURSIVE reports AS (
  SELECT staff_id, first_name, last_name, reports_to
  FROM staff
  WHERE staff_id = 1
  UNION ALL
  SELECT s.staff_id, s.first_name, s.last_name, s.reports_to
  FROM staff s
  JOIN reports r ON s.reports_to = r.staff_id
)
SELECT * FROM reports;

-- Explanation: Finds all staff members reporting (directly or indirectly) to manager with staff_id=1.
--  Output:
-- | staff_id | first_name | reports_to |
-- | 2 | JESSICA | 1 |
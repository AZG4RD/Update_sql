-- =============================================================
-- Task: Applying the UPDATE Statement
-- Database: Pagila (PostgreSQL)
-- =============================================================


-- =============================================================
-- Step 1: Update rental_duration and rental_rate for Interstellar
-- New values: rental_duration = 21 (3 weeks), rental_rate = 9.99
-- =============================================================

UPDATE film
SET
    rental_duration = 21,
    rental_rate     = 9.99,
    last_update     = NOW()
WHERE title = 'Interstellar';

-- Verify
SELECT film_id, title, rental_duration, rental_rate
FROM film
WHERE title = 'Interstellar';


-- =============================================================
-- Step 2: Find a customer with at least 10 rentals and 10 payments
-- =============================================================

-- First, find such a customer
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(DISTINCT r.rental_id)  AS rental_count,
    COUNT(DISTINCT p.payment_id) AS payment_count
FROM customer c
JOIN rental r  ON c.customer_id = r.customer_id
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email
HAVING COUNT(DISTINCT r.rental_id) >= 10
   AND COUNT(DISTINCT p.payment_id) >= 10
ORDER BY rental_count DESC
LIMIT 1;


-- =============================================================
-- Step 3: Update that customer's personal data to yours
-- Replace customer_id with the one found above if needed
-- =============================================================

UPDATE customer
SET
    first_name  = 'Arman',
    last_name   = 'Zhumatayev',
    email       = 'arman.zhumatayev@email.com',
    create_date = CURRENT_DATE,
    last_update = NOW()
WHERE customer_id = (
    SELECT c.customer_id
    FROM customer c
    JOIN rental r  ON c.customer_id = r.customer_id
    JOIN payment p ON c.customer_id = p.customer_id
    GROUP BY c.customer_id
    HAVING COUNT(DISTINCT r.rental_id) >= 10
       AND COUNT(DISTINCT p.payment_id) >= 10
    ORDER BY COUNT(DISTINCT r.rental_id) DESC
    LIMIT 1
);

-- Verify customer update
SELECT customer_id, first_name, last_name, email, create_date
FROM customer
WHERE first_name = 'Arman' AND last_name = 'Zhumatayev';
-- ============================================================================
-- VBIS - Chapter 3 Practice Assignment
-- Mandatory SQL Queries (PostgreSQL)
-- Exercises: 3.11 (a-d), 3.15 (a-c), 3.24, 3.25
-- ============================================================================

-- Exercise 3.11(a)
SELECT DISTINCT s.ID, s.name
FROM student AS s
JOIN takes AS t ON s.ID = t.ID
JOIN course AS c ON t.course_id = c.course_id
WHERE c.dept_name = 'Comp. Sci.';

-- Exercise 3.11(b)
SELECT s.ID, s.name
FROM student AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM takes AS t
    WHERE t.ID = s.ID
      AND t.year < 2017
);

-- Exercise 3.11(c)
SELECT dept_name, MAX(salary) AS max_salary
FROM instructor
GROUP BY dept_name;

-- Exercise 3.11(d)
SELECT MIN(max_salary) AS min_of_max_salaries
FROM (
    SELECT dept_name, MAX(salary) AS max_salary
    FROM instructor
    GROUP BY dept_name
) AS dept_max;

-- Exercise 3.15(a)
SELECT c.ID, c.customer_name
FROM customer AS c
WHERE NOT EXISTS (
    SELECT b.branch_name
    FROM branch AS b
    WHERE b.branch_city = 'Brooklyn'
    EXCEPT
    SELECT a.branch_name
    FROM depositor AS d
    JOIN account AS a ON d.account_number = a.account_number
    WHERE d.ID = c.ID
);

-- Exercise 3.15(b)
SELECT SUM(amount) AS total_loan_amount
FROM loan;

-- Exercise 3.15(c)
SELECT branch_name
FROM branch
WHERE assets > SOME (
    SELECT assets
    FROM branch
    WHERE branch_city = 'Brooklyn'
);

-- Exercise 3.24
SELECT s.ID, s.name
FROM student AS s
JOIN advisor AS a ON s.ID = a.s_ID
JOIN instructor AS i ON a.i_ID = i.ID
WHERE s.dept_name = 'Accounting'
  AND i.dept_name = 'Physics';

-- Exercise 3.25
SELECT dept_name
FROM department
WHERE budget > (
    SELECT budget
    FROM department
    WHERE dept_name = 'Philosophy'
)
ORDER BY dept_name ASC;

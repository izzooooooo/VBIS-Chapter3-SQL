-- ============================================================================
-- VBIS - Chapter 3 Practice Assignment
-- Additional SQL Queries (PostgreSQL)
-- Exercises: 3.26, 3.27, 3.28, 3.31, 3.32, 3.33, 3.34, 3.35
-- ============================================================================

-- Exercise 3.26
SELECT course_id, ID
FROM takes
GROUP BY course_id, ID
HAVING COUNT(*) >= 3
ORDER BY course_id ASC;

-- Exercise 3.27
SELECT ID
FROM (
    SELECT ID, course_id
    FROM takes
    GROUP BY ID, course_id
    HAVING COUNT(*) >= 2
) AS retaken_courses
GROUP BY ID
HAVING COUNT(course_id) >= 3;

-- Exercise 3.28
SELECT i.ID, i.name
FROM instructor AS i
WHERE NOT EXISTS (
    SELECT c.course_id
    FROM course AS c
    WHERE c.dept_name = i.dept_name
    EXCEPT
    SELECT t.course_id
    FROM teaches AS t
    WHERE t.ID = i.ID
)
ORDER BY i.name ASC;

-- Exercise 3.31
SELECT i.ID, i.name
FROM instructor AS i
WHERE NOT EXISTS (
    SELECT 1
    FROM teaches AS te
    JOIN takes AS ta
      ON te.course_id = ta.course_id
     AND te.sec_id = ta.sec_id
     AND te.semester = ta.semester
     AND te.year = ta.year
    WHERE te.ID = i.ID
      AND ta.grade = 'A'
);

-- Exercise 3.32
SELECT i.ID, i.name
FROM instructor AS i
WHERE NOT EXISTS (
    SELECT 1
    FROM teaches AS te
    JOIN takes AS ta
      ON te.course_id = ta.course_id
     AND te.sec_id = ta.sec_id
     AND te.semester = ta.semester
     AND te.year = ta.year
    WHERE te.ID = i.ID
      AND ta.grade = 'A'
)
AND EXISTS (
    SELECT 1
    FROM teaches AS te
    JOIN takes AS ta
      ON te.course_id = ta.course_id
     AND te.sec_id = ta.sec_id
     AND te.semester = ta.semester
     AND te.year = ta.year
    WHERE te.ID = i.ID
      AND ta.grade IS NOT NULL
);

-- Exercise 3.33
SELECT DISTINCT c.course_id, c.title
FROM course AS c
JOIN section AS sec ON c.course_id = sec.course_id
JOIN time_slot AS ts ON sec.time_slot_id = ts.time_slot_id
WHERE c.dept_name = 'Comp. Sci.'
  AND ts.end_hr >= 12;

-- Exercise 3.34
SELECT course_id, sec_id, year, semester, COUNT(ID) AS num
FROM takes
GROUP BY course_id, sec_id, year, semester;

-- Exercise 3.35
WITH sec_enrollment AS (
    SELECT course_id, sec_id, year, semester, COUNT(ID) AS num
    FROM takes
    GROUP BY course_id, sec_id, year, semester
)
SELECT course_id, sec_id, year, semester, num
FROM sec_enrollment
WHERE num = (SELECT MAX(num) FROM sec_enrollment);

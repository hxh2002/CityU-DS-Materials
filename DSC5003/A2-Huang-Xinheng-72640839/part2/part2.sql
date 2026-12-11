-- part2a
SELECT DISTINCT e.ename, e.age
FROM Emp AS e
WHERE EXISTS (
    SELECT 1
    FROM Works AS w
    JOIN Dept AS d ON d.did = w.did
    WHERE w.eid = e.eid AND d.dname = 'Hardware'
)
AND EXISTS (
    SELECT 1
    FROM Works AS w
    JOIN Dept AS d ON d.did = w.did
    WHERE w.eid = e.eid AND d.dname = 'Software'
)
ORDER BY e.ename, e.age;

-- part2b
SELECT DISTINCT e.ename
FROM Emp AS e
WHERE NOT EXISTS (
    SELECT 1
    FROM Works AS w
    JOIN Dept AS d ON d.did = w.did
    WHERE w.eid = e.eid AND e.salary <= d.budget
)
ORDER BY e.ename;

-- part2c
SELECT DISTINCT e.ename, e.age
FROM Emp AS e
WHERE EXISTS (
    SELECT 1 FROM Dept AS d WHERE d.managerid = e.eid
)
AND NOT EXISTS (
    SELECT 1
    FROM Dept AS d
    WHERE d.managerid = e.eid AND d.budget <= 1000000
)
ORDER BY e.ename, e.age;

-- part2d
SELECT DISTINCT e.ename
FROM Emp AS e
JOIN Dept AS d ON d.managerid = e.eid
WHERE d.budget = (SELECT MAX(budget) FROM Dept)
ORDER BY e.ename;

-- part2e
SELECT did, COUNT(DISTINCT eid) AS employee_count
FROM Works
GROUP BY did
HAVING SUM(pct_time) >= 2000
ORDER BY did;

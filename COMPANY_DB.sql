Q1. Projects involving employee ‘Scott’

👉 Condition:

Either works on project
OR manages department controlling project
SELECT DISTINCT P.PNo
FROM PROJECT P, DEPARTMENT D, EMPLOYEE E, WORKS_ON W
WHERE P.DNo = D.DNo
AND (
    (E.Name LIKE '%Scott%' AND E.SSN = W.SSN AND W.PNo = P.PNo)
    OR
    (E.Name LIKE '%Scott%' AND E.SSN = D.MgrSSN)
);

✅ Q2. Salary after 10% raise (IoT project)
SELECT E.Name, E.Salary, (E.Salary * 1.10) AS New_Salary
FROM EMPLOYEE E, WORKS_ON W, PROJECT P
WHERE E.SSN = W.SSN
AND W.PNo = P.PNo
AND P.PName = 'IoT';

✅ Q3. Salary stats for ‘Accounts’ department
SELECT SUM(E.Salary) AS Total_Salary,
       MAX(E.Salary) AS Max_Salary,
       MIN(E.Salary) AS Min_Salary,
       AVG(E.Salary) AS Avg_Salary
FROM EMPLOYEE E, DEPARTMENT D
WHERE E.DNo = D.DNo
AND D.DName = 'Accounts';

✅ Q4. Employees working on ALL projects of Dept 5 (NOT EXISTS)
SELECT E.Name
FROM EMPLOYEE E
WHERE NOT EXISTS (
    SELECT P.PNo
    FROM PROJECT P
    WHERE P.DNo = 5
    AND NOT EXISTS (
        SELECT *
        FROM WORKS_ON W
        WHERE W.SSN = E.SSN
        AND W.PNo = P.PNo
    )
);


✔ This is important pattern → “for all” = double NOT EXISTS

✅ Q5. Dept with >5 employees & count earning > 6,00,000
SELECT E.DNo, COUNT(*) AS High_Salary_Count
FROM EMPLOYEE E
WHERE E.Salary > 600000
AND E.DNo IN (
    SELECT DNo
    FROM EMPLOYEE
    GROUP BY DNo
    HAVING COUNT(*) > 5
)
GROUP BY E.DNo;
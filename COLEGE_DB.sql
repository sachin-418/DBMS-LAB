Q1. Students in 4th sem ‘C’ section
SELECT S.*
FROM STUDENT S, CLASS C, SEMSEC SS
WHERE S.USN = C.USN
AND C.SSID = SS.SSID
AND SS.SEM = 4
AND SS.SEC = 'C';


✔ Logic: Join STUDENT → CLASS → SEMSEC

✅ Q2. Count of male & female students (sem + section)
SELECT SS.SEM, SS.SEC, S.GENDER, COUNT(*) AS TOTAL
FROM STUDENT S, CLASS C, SEMSEC SS
WHERE S.USN = C.USN
AND C.SSID = SS.SSID
GROUP BY SS.SEM, SS.SEC, S.GENDER
ORDER BY SS.SEM, SS.SEC;


✔ Output: separate count for Male/Female in each sem & section

✅ Q3. View for Test1 marks of student ‘1BI15CS101’
CREATE VIEW TEST1_VIEW AS
SELECT USN, SUBCODE, TEST1
FROM IAMARKS
WHERE USN = '1BI15CS101';


✔ Creates reusable view

✅ Q4. Update FinalIA (best 2 of 3 tests)

👉 Core idea: drop lowest, take average of best 2

UPDATE IAMARKS
SET FinalIA = (
    (TEST1 + TEST2 + TEST3 
     - LEAST(TEST1, TEST2, TEST3)) / 2
);


✔ LEAST() removes lowest mark

✅ Q5. Categorize students (only 8th sem A/B/C)
SELECT S.USN, S.SNAME, SS.SEM, SS.SEC,
CASE
    WHEN I.FINALIA BETWEEN 17 AND 20 THEN 'Outstanding'
    WHEN I.FINALIA BETWEEN 12 AND 16 THEN 'Average'
    ELSE 'Weak'
END AS CATEGORY
FROM STUDENT S, CLASS C, SEMSEC SS, IAMARKS I
WHERE S.USN = C.USN
AND C.SSID = SS.SSID
AND S.USN = I.USN
AND SS.SEM = 8
AND SS.SEC IN ('A','B','C');
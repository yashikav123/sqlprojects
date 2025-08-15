SELECT DISTINCT s1.id, s1.visit_date, s1.people
FROM Stadium s1
JOIN Stadium s2 ON DATEDIFF(s2.visit_date, s1.visit_date) = 1
JOIN Stadium s3 ON DATEDIFF(s3.visit_date, s1.visit_date) = 2
WHERE s1.people >= 100 AND s2.people >= 100 AND s3.people >= 100
ORDER BY s1.visit_date;

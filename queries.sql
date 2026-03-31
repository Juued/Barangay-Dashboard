-- Users per barangay
SELECT barangay, COUNT(*) AS total
FROM users
GROUP BY barangay;

-- Gender distribution
SELECT gender, COUNT(*) AS total
FROM users
GROUP BY gender;

-- Age groups
SELECT 
CASE
    WHEN age < 18 THEN 'Minor'
    WHEN age <= 59 THEN 'Adult'
    ELSE 'Senior'
END AS age_group,
COUNT(*) AS total
FROM users
GROUP BY age_group;
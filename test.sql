USE world_xs8; -- world_xs8 gets replaced with your own Schema

SELECT *
FROM animal a
JOIN employee e
ON a.employee_id = e.employee_id;

SELECT a.name AS animal_name,
       e.first_name,
       e.last_name
FROM animal a
JOIN vet v
ON a.employee_id = v.employee_id
JOIN employee e
ON v.employee_id = e.employee_id;

SELECT *
FROM animal
WHERE status = 'Healthy';

SELECT c.first_name, c.last_name, m.status
FROM customer c
JOIN membership m
ON c.customer_id = m.customer_id
WHERE m.status = 'Active';

SELECT *
FROM employee e
LEFT JOIN Vet v
ON e.employee_id = v.employee_id;

SELECT e.first_name, e.last_name, COUNT(a.animal_id) AS total_animals
FROM vet v
JOIN employee e
ON v.employee_id = e.employee_id
LEFT JOIN animal a
ON v.employee_id = a.employee_id
GROUP BY e.employee_id, e.first_name, e.last_name;

-- To clear the tables
DROP TABLE IF EXISTS Animal;
DROP TABLE IF EXISTS Vet;
DROP TABLE IF EXISTS Membership;
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS Employee;

USE world_xs8;

CREATE TABLE Employee(
	employee_id INT PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    role VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE Vet(
	employee_id INT PRIMARY KEY,
    section VARCHAR(50),
    
    CONSTRAINT fk_vet_employee FOREIGN KEY (employee_id) 
    REFERENCES Employee(employee_id) ON DELETE CASCADE
);

CREATE TABLE Animal(
	animal_id INT PRIMARY KEY,
	sex VARCHAR(10),
    status VARCHAR(50),
    age INT,
    name VARCHAR(50),
    employee_id INT NOT NULL,
    
    CONSTRAINT chk_animal_status
    CHECK (status IN('HEALTHY', 'Under Treatment', 'Recovering')),
    
    CONSTRAINT chk_animal_sex
    CHECK (sex IN('Male', 'Female')),
    
    CONSTRAINT fk_animal_employee FOREIGN KEY (employee_id) 
    REFERENCES Vet(employee_id) ON DELETE RESTRICT
);

CREATE TABLE Customer(
	customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT NOT NULL,
    phone_number VARCHAR(20),
    
    CONSTRAINT chk_customer_age
    CHECK (age >= 16 AND age <= 125)
);

CREATE TABLE Membership(
	membership_id INT PRIMARY KEY,
    status VARCHAR(50),
    customer_id INT NOT NULL,
    
    CONSTRAINT chk_membership_status
    CHECK (status IN('Active','Expired')),
    
    CONSTRAINT fk_membership_customer
    FOREIGN KEY (customer_id) 
    REFERENCES Customer(customer_id) ON DELETE RESTRICT
);

USE world_xs8;
SELECT *
FROM animal a
JOIN Employee e
ON a.employee_id = e.employee_id;


DROP TABLE IF EXISTS Animal;
DROP TABLE IF EXISTS Vet;
DROP TABLE IF EXISTS Membership;
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS Employee;

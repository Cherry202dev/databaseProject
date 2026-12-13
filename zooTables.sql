USE zoodb; -- zoodb, gets replaced with your own database name

CREATE TABLE employee(
	employee_id INT PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    role VARCHAR(50),
    age int,
    phone_number VARCHAR(20)
);

CREATE TABLE vet(
	employee_id INT PRIMARY KEY,
    section VARCHAR(50),
    treatment VARCHAR(50),
    
    CONSTRAINT fk_vet_employee FOREIGN KEY (employee_id) 
    REFERENCES Employee(employee_id) ON DELETE RESTRICT
);

CREATE TABLE genus(
	genus_id INT PRIMARY KEY,
    genus_name VARCHAR(50)
);

Create TABLE habitat(
	habitat_id INT PRIMARY KEY,
    habitat_name VARCHAR(50)
);

CREATE TABLE species(
	species_id INT PRIMARY KEY,
    species_name VARCHAR(50),
    common_name VARCHAR(50),
    genus_id INT NOT NULL,
    
    CONSTRAINT fk_species_genus FOREIGN KEY (genus_id) 
    REFERENCES Genus(genus_id)
);

CREATE TABLE speciesHabitat(
	species_id INT,
    habitat_id INT,
    
    PRIMARY KEY(species_id, habitat_id),
    
    CONSTRAINT fk_species FOREIGN KEY (species_id) 
    REFERENCES Species(species_id),
    
    CONSTRAINT fk_habitat FOREIGN KEY (habitat_id) 
    REFERENCES Habitat(habitat_id)
);

CREATE TABLE animal(
	animal_id INT PRIMARY KEY,
    name VARCHAR(50),
    mass DECIMAL(10,2),
    status VARCHAR(50),
    employee_id INT,
    species_id INT,
    
    CONSTRAINT chk_animal_status
    CHECK (status IN('Healthy', 'Under Treatment', 'Recovering')),
    
    CONSTRAINT fk_animal_employee FOREIGN KEY (employee_id) 
    REFERENCES Vet(employee_id) ON DELETE RESTRICT,
    
    CONSTRAINT fk_animal_species FOREIGN KEY (species_id)
    REFERENCES Species(species_id)
);


CREATE TABLE customer(
	customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT NOT NULL,
    phone_number VARCHAR(20),
    
    CONSTRAINT chk_customer_age
    CHECK (age >= 16 AND age <= 125)
);

CREATE TABLE membership(
	membership_id BIGINT PRIMARY KEY,
    status VARCHAR(50),
    customer_id INT NOT NULL UNIQUE,
    
    CONSTRAINT chk_membership_status
    CHECK (status IN('Active','Expired')),
    
    CONSTRAINT fk_membership_customer
    FOREIGN KEY (customer_id) 
    REFERENCES Customer(customer_id) ON DELETE RESTRICT
);

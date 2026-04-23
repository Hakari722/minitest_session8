CREATE DATABASE mini_test;
USE mini_test;

CREATE TABLE Department (
	dept_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    dept_name  VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE Employee(
	emp_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    emp_name VARCHAR(100) NOT NULL,
    gender INT default 1,
    birth_date DATE ,
    salary DECIMAL (10,2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department (dept_id) ON UPDATE CASCADE
);

CREATE TABLE Project(
	project_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    project_name VARCHAR(150) NOT NULL,
    emp_id INT, 
    FOREIGN KEY (emp_id)  REFERENCES Employee(emp_id),
    start_date DATE ,
    end_date DATE
);
ALTER TABLE Employee
ADD COLUMN email VARCHAR(100) UNIQUE;

ALTER TABLE Project
MODIFY COLUMN project_name VARCHAR(200) NOT NULL;

ALTER TABLE Project
ADD CONSTRAINT chk_project_date
CHECK (end_date >= start_date);

INSERT INTO Department(dept_name, location)
VALUES
('IT', 'Ha Noi'),
('HR', 'HCM'),
('Marketing', 'DaNang');

INSERT INTO Employee(emp_name, gender, birth_date, salary, dept_id )
VALUES
('Nguyen Van A', 1, '1990-01-15', 1500, 1),
('Tran Thi B', 0, '1995-05-20', 1200, 1),
('Le Minh C', 1, '1988-10-10', 2000, 2),
('Pham Thi D', 0, '1992-12-05', 1800, 3);

INSERT INTO Project (project_id, project_name, emp_id, start_date, end_date)
VALUES 
(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
(103, 'Marketing Campaign', 4, '2024-03-01', NULL);
-- UPDATE Project
-- SET project_name = VARCHAR(200);

UPDATE Employee
SET salary = salary + 200
WHERE dept_id = 1;

UPDATE Project
SET end_date = '2024-12-31'
WHERE end_date IS NULL AND project_id > 0;





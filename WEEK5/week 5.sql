use eid;
CREATE TABLE DEPARTMENT (
    dept_no INT PRIMARY KEY,
    dept_name VARCHAR(30) NOT NULL,
    location VARCHAR(30) NOT NULL
);
DESC DEPARTMENT;



CREATE TABLE EMPLOYEE (
    emp_no INT PRIMARY KEY,
    emp_name VARCHAR(30) NOT NULL,
    manager_id INT,
    hire_date DATE NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    dept_no INT NOT NULL,

    FOREIGN KEY (manager_id)
    REFERENCES EMPLOYEE(emp_no),

    FOREIGN KEY (dept_no)
    REFERENCES DEPARTMENT(dept_no),

    CHECK (manager_id IS NULL OR manager_id <> emp_no),
    CHECK (salary >= 0)
);

DESC EMPLOYEE;


CREATE TABLE PROJECT (
    project_no INT PRIMARY KEY,
    project_name VARCHAR(30) NOT NULL,
    location VARCHAR(30) NOT NULL
);
DESC PROJECT ;


CREATE TABLE WORKS_ON (
    emp_no INT,
    project_no INT,
    job_role VARCHAR(30),

    PRIMARY KEY (emp_no, project_no),

    FOREIGN KEY (emp_no)
    REFERENCES EMPLOYEE(emp_no),

    FOREIGN KEY (project_no)
    REFERENCES PROJECT(project_no)
);
DESC WORKS_ON;




CREATE TABLE INCENTIVE (
    emp_no INT,
    incentive_date DATE,
    incentive_amount DECIMAL(10,2),

    PRIMARY KEY (emp_no, incentive_date),

    FOREIGN KEY (emp_no)
    REFERENCES EMPLOYEE(emp_no),

    CHECK (incentive_amount >= 0)
);
DESC INCENTIVE;





INSERT INTO DEPARTMENT VALUES
(10, 'HR', 'Bengaluru'),
(20, 'IT', 'Hyderabad'),
(30, 'Finance', 'Mysuru'),
(40, 'Sales', 'Chennai'),
(50, 'Marketing', 'Bengaluru'),
(60, 'Development', 'Hyderabad');


SELECT * FROM DEPARTMENT;

INSERT INTO EMPLOYEE VALUES
(101, 'Arun', NULL, '2015-01-10', 90000, 10),
(102, 'Priya', 101, '2018-03-15', 60000, 10),
(103, 'Rahul', 101, '2019-06-20', 75000, 20),
(104, 'Sneha', 103, '2020-02-10', 50000, 20),
(105, 'Kiran', 101, '2017-08-12', 80000, 30),
(106, 'Divya', 105, '2021-04-18', 45000, 30);

SELECT * FROM EMPLOYEE;

INSERT INTO PROJECT VALUES
(1, 'Website', 'Bengaluru'),
(2, 'Mobile App', 'Hyderabad'),
(3, 'Banking System', 'Mysuru'),
(4, 'E-Commerce', 'Chennai'),
(5, 'AI Project', 'Bengaluru'),
(6, 'Cloud System', 'Hyderabad');


SELECT * FROM project;

INSERT INTO WORKS_ON VALUES
(101, 1, 'Manager'),
(102, 1, 'Developer'),
(103, 2, 'Team Leader'),
(104, 2, 'Tester'),
(105, 3, 'Analyst'),
(106, 5, 'Developer'),
(102, 5, 'Designer'),
(103, 6, 'Developer');

SELECT * FROM works_on;


INSERT INTO INCENTIVE VALUES
(101, '2019-02-10', 5000),
(102, '2019-02-15', 3000),
(103, '2019-02-20', 7000),
(104, '2019-02-25', 2000),
(105, '2019-03-10', 4000),
(101, '2019-03-15', 6000);

SELECT * FROM incentive;

SELECT DISTINCT E.emp_no
FROM EMPLOYEE E
JOIN WORKS_ON W
ON E.emp_no = W.emp_no
JOIN PROJECT P
ON W.project_no = P.project_no
WHERE P.location IN
('Bengaluru', 'Hyderabad', 'Mysuru');


SELECT E.emp_no
FROM EMPLOYEE E
WHERE NOT EXISTS (
    SELECT 1
    FROM INCENTIVE I
    WHERE E.emp_no = I.emp_no
);


/* 3. DISPLAY EMPLOYEE NAME, NUMBER,
      DEPARTMENT, JOB ROLE, DEPARTMENT
      LOCATION AND PROJECT LOCATION
      WHERE BOTH LOCATIONS ARE SAME */

SELECT
    E.emp_name,
    E.emp_no,
    D.dept_name,
    W.job_role,
    D.location AS department_location,
    P.location AS project_location
FROM EMPLOYEE E
JOIN DEPARTMENT D
ON E.dept_no = D.dept_no
JOIN WORKS_ON W
ON E.emp_no = W.emp_no
JOIN PROJECT P
ON W.project_no = P.project_no
WHERE D.location = P.location;





CREATE TABLE branches
(
    branchname VARCHAR(30) PRIMARY KEY,
    branchcity VARCHAR(30),
    assests INT NOT NULL CHECK (assests >= 0)
);

CREATE TABLE bankaccount
(
    accno INT PRIMARY KEY,
    branchname VARCHAR(30),
    balance INT NOT NULL CHECK (balance >= 0),
    FOREIGN KEY (branchname) REFERENCES branches(branchname)
);

CREATE TABLE customer
(
    cname VARCHAR(30) PRIMARY KEY,
    cstreet VARCHAR(30) NOT NULL,
    ccity VARCHAR(30) NOT NULL
);

CREATE TABLE deposite
(
    cname VARCHAR(30),
    accno INT,
    FOREIGN KEY (cname) REFERENCES customer(cname),
    FOREIGN KEY (accno) REFERENCES bankaccount(accno)
);

CREATE TABLE loans
(
    loanno INT PRIMARY KEY,
    branchname VARCHAR(30),
    amount INT NOT NULL CHECK (amount >= 0),
    FOREIGN KEY (branchname) REFERENCES branches(branchname)
);

CREATE TABLE borrower
(
    cname VARCHAR(30),
    loanno INT,
    FOREIGN KEY (cname) REFERENCES customer(cname),
    FOREIGN KEY (loanno) REFERENCES loans(loanno)
);

INSERT INTO branches VALUES
('SBI_CHAMARAJPET','BANGLORE',50000),
('SBI_RESIDENCYROAD','BANGLORE',10000),
('SBI_SHIVAJIROAD','BOMBAY',20000),
('SBIPARLIMENTROAD','DELHI',10000),
('SBI_JANTARMANTAR','DELHI',20000);

INSERT INTO bankaccount VALUES
(1,'SBI_CHAMARAJPET',2000),
(2,'SBI_RESIDENCYROAD',5000),
(3,'SBI_SHIVAJIROAD',6000),
(4,'SBIPARLIMENTROAD',9000),
(5,'SBI_JANTARMANTAR',8000),
(6,'SBI_SHIVAJIROAD',4000),
(8,'SBI_RESIDENCYROAD',4000),
(9,'SBIPARLIMENTROAD',3000),
(10,'SBI_RESIDENCYROAD',5000),
(11,'SBI_JANTARMANTAR',2000);

INSERT INTO customer VALUES
('avinash','bull_temple_road','banglore'),
('dinesh','bannerugatta_road','banglore'),
('mohan','national_college_road','banglore'),
('nikil','akbar_road','delhi'),
('ravi','prithviraj_road','delhi');

INSERT INTO deposite VALUES
('avinash',1),
('dinesh',2),
('nikil',4),
('ravi',5),
('avinash',8),
('nikil',9),
('dinesh',10),
('nikil',11);

INSERT INTO loans VALUES
(1,'SBI_CHAMARAJPET',1000),
(2,'SBI_RESIDENCYROAD',2000),
(3,'SBI_SHIVAJIROAD',3000),
(4,'SBIPARLIMENTROAD',4000),
(5,'SBI_JANTARMANTAR',5000);

INSERT INTO borrower VALUES
('avinash',1),
('dinesh',2),
('nikil',3),
('mohan',4),
('ravi',5);



SELECT * FROM loans
ORDER BY amount DESC;

SELECT cname FROM borrower
UNION
SELECT cname FROM deposite;

CREATE OR REPLACE VIEW branch_loan AS
SELECT branchname, SUM(amount) AS total_loan
FROM loans
GROUP BY branchname;

SELECT * FROM branch_loan;

SET SQL_SAFE_UPDATES = 0;

UPDATE branches
SET assests = assests * 1.05;

SET SQL_SAFE_UPDATES = 1;
SELECT * FROM branches;

SELECT d.cname
FROM deposite d
JOIN bankaccount b ON d.accno = b.accno
JOIN branches br ON b.branchname = br.branchname
WHERE br.branchcity = 'DELHI'
GROUP BY d.cname
HAVING COUNT(DISTINCT br.branchname) =
(
    SELECT COUNT(*)
    FROM branches
    WHERE branchcity = 'DELHI'
);

SELECT DISTINCT b.cname
FROM borrower b
WHERE b.cname NOT IN
(
    SELECT cname FROM deposite
);

SELECT DISTINCT br.cname
FROM borrower br
JOIN loans l ON br.loanno = l.loanno
WHERE l.branchname IN
(
    SELECT branchname FROM branches
    WHERE branchcity = 'BANGLORE'
)
AND br.cname IN
(
    SELECT d.cname
    FROM deposite d
    JOIN bankaccount b ON d.accno = b.accno
    JOIN branches r ON b.branchname = r.branchname
    WHERE r.branchcity = 'BANGLORE'
);

SELECT branchname
FROM branches
WHERE assests > ALL
(
    SELECT assests
    FROM branches
    WHERE branchcity = 'BANGLORE'
);

DELETE FROM deposite
WHERE accno IN
(
    SELECT accno FROM bankaccount
    WHERE branchname IN
    (
        SELECT branchname FROM branches
        WHERE branchcity = 'BOMBAY'
    )
);

DELETE FROM bankaccount
WHERE branchname IN
(
    SELECT branchname FROM branches
    WHERE branchcity = 'BOMBAY'
);


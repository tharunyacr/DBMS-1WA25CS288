use eid;


/* 1. LIST THE NAMES OF MANAGERS
      WITH THE MOST EMPLOYEES */

SELECT E.emp_name
FROM EMPLOYEE E
JOIN EMPLOYEE M
ON E.emp_no = M.manager_id
GROUP BY E.emp_no, E.emp_name
HAVING COUNT(M.emp_no) >= ALL (
    SELECT COUNT(*)
    FROM EMPLOYEE
    WHERE manager_id IS NOT NULL
    GROUP BY manager_id
);



SELECT M.emp_name
FROM EMPLOYEE M
JOIN EMPLOYEE E
ON M.emp_no = E.manager_id
GROUP BY M.emp_no, M.emp_name, M.salary
HAVING M.salary > AVG(E.salary); 


/* 3. FIND THE NAME OF TOP-LEVEL
      MANAGER OF EACH DEPARTMENT */

SELECT
    E.emp_no,
    E.emp_name,
    E.dept_no,
    E.manager_id
FROM EMPLOYEE E
LEFT JOIN EMPLOYEE M
ON E.manager_id = M.emp_no;


/* 4. FIND EMPLOYEE DETAILS WHO GOT
      SECOND MAXIMUM INCENTIVE
      IN FEBRUARY 2019 */

SELECT E.*, I.incentive_amount, I.incentive_date
FROM EMPLOYEE E
JOIN INCENTIVE I
ON E.emp_no = I.emp_no
WHERE I.incentive_date >= '2019-02-01'
AND I.incentive_date < '2019-03-01'
AND I.incentive_amount = (

    SELECT MAX(incentive_amount)
    FROM INCENTIVE
    WHERE incentive_date >= '2019-02-01'
    AND incentive_date < '2019-03-01'
    AND incentive_amount < (

        SELECT MAX(incentive_amount)
        FROM INCENTIVE
        WHERE incentive_date >= '2019-02-01'
        AND incentive_date < '2019-03-01'
    )
);


/* 5. DISPLAY EMPLOYEES WORKING
      IN THE SAME DEPARTMENT
      WHERE THEIR MANAGER WORKS */

SELECT
    E.emp_no,
    E.emp_name
FROM EMPLOYEE E
JOIN EMPLOYEE M
ON E.manager_id = M.emp_no
WHERE E.dept_no = M.dept_no;





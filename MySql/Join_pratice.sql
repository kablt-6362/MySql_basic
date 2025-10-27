-- JOIN은 왜 사용하는가?
-- 정규화 떄문에 단일행에대한 완벽한 정보는 여러 테이블로 나뉘어지게 된다
-- JOIN을 사용하는 이유는 흩어져 있는 관련된 데이터를 마치 하나의 
-- 큰 테이블에 있는 것처럼 효율적으로 한 번에 가져와서 보기 위해서이다.

CREATE DATABASE join_basic;
USE join_basic;

CREATE TABLE Employees(
	employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id INT
    );
    
CREATE TABLE Departments(
	department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

-- 테이블 생성후 외래키 설정
ALTER TABLE Employees
ADD CONSTRAINT fk_department
FOREIGN KEY (department_id)
REFERENCES Departments(department_id)
; 

INSERT INTO Departments (department_id,department_name) VALUES 
(101,'인사'),
(102,'개발'),
(103,'영업'),
(104,'채무');
INSERT INTO Departments (department_id,department_name) VALUES
(105,'기획');

INSERT INTO Employees(employee_id,name,department_id) VALUES
(1,'홍길동',101),
(2,'김철수',102),
(3,'이영희',105),
(4,'박민수',103),
(5,'최지아',NULL);

SELECT*FROM Employees;
SELECT*FROM Departments;

-- INNER JOIN 
SELECT
em.name, de.department_name
FROM Employees em INNER JOIN Departments de
ON em.department_id = de.department_id;
SELECT
*
FROM Employees em INNER JOIN Departments de
ON em.department_id = de.department_id;
-- LEFT JOIN
SELECT
em.name,
de.department_name
FROM Employees em LEFT JOIN Departments de
ON em.department_id = de.department_id; 
-- RIGHT JOIN
SELECT
em.name,de.department_name
FROM Employees em RIGHT JOIN Departments de
ON em.department_id = de.department_id; 

-- self JOIN
ALTER TABLE Employees
ADD manager_id INt;

UPDATE Employees Set manager_id = 1 WHERE employee_id IN (2,4);
UPDATE Employees SET manager_id = 2 WHERE employee_id =5;
UPDATE Employees SEt manager_id = NULL WHERE employee_id =1;

SELECT*FROM Employees;
SELECT*FROM Departments;

SELECT
e1.name AS Emname,
e2.name AS Maname
FROM Employees e1 INNER JOIN Employees e2
ON e1.manager_id = e2.employee_id;
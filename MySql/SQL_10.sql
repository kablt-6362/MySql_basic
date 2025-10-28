-- TRANSACTION  
CREAte DATABASE ACCOUNT;
USE account;

CREATE TABLE accounts (
	id	INT PRIMARY KEY auto_increment,
    name VARCHAR(50),
    balance INT
);

INSERT INTO accounts (name,balance) VALUES ('KIM',100000);
INSERt INTO accounts (name,balance) VALUES ('Lee',200000);
SELECT*FROM accounts;

-- 입금과 송금은 하나의 과정이다
START TRANSACTION; 
UPDATE accounts SET balance = balance +10000
WHERE id =1;
UPDATE accounts SET balance = balance -10000
WHERE id =2;
COMMIT;
ROLLBACK;

-- SAVEPOINT

START TRANSACTION;

INSERt INTO accounts (name,balance)
VALUES ('hung',0);

SAVEPOINT sp1;

INSERt INTO accounts (name,balance)
VALUES ('Sung',99999999999);

SAVEPOINT sp2;
ROLLBACK TO SAVEPOINT sp1;

COMMIT;
INSERT INTO accounts (name,balance)
VALUES ('test',0);

SELECT*FROM accounts;
DELETE FROM accounts WHERE id=7;

SET @@autocommit =1;--  0 자동커밋 오프, 1은 온 0으로 꺼져있으면 쿼리 실행후 commit;따로 실행해줘야 다른사람이 볼떄 변경된 데이터베이스 열람가능
SELECT @@autocommit;
 
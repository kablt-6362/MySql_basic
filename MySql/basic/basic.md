# Sql 함수 정리`

# DDL : 구조 정의어

## CREATE

- 객체를 생성함
- CREATE DATABASE (데이터베이스 or 테이블명)
- CREATE TABLE students ( id INT PRIMARY KEY, name VARCHAR(100) );

## DROP

- 객체를 완전히 삭제함
- DROP DATABASE or TABLE (데이터베이스명or테이블명)

## TRUNCATE

- 테이블의 모든 행을 빠르게 삭제하며, 뼈대(속성)은 남겨 둔다.
- TRUNCATE TABLE 테이블명

## ALTER

### ADD

- 테이블에 새로운 컬럼을 추가한다
- ALTER TABLE [테이블 이름] ADD [컬럼 이름] [데이터 타입] [제약조건]
- ALTER TABLE students ADD age INT;

### MODIFY

- 기존 컬럼의 데이터 타입이나 제약조건을 수정한다
- ALTER TABLE [테이블 이름] MODIFY [컬럼 이름] [새로운 데이터 타입] [새 제약조건]
- ALTER TABLE students MODIFY email VARCHAR(255)

### CHANGE

- 기존 컬럼의 이름과 데이터 타입 및 제약조건을 모두 수정한다.
- ALTER TABLE [테이블 이름] CHANGE [이전 컬럼 이름] [새 컬럼 이름] [새 데이터 타입] [새 제약조건]
- ALTER TABLE students CHANGE email user_email VARCHAR(255) UNIQUE;

### DROP

- 기존 컬럼을 **제거(삭제)**합니다.
- ALTER TABLE [테이블 이름] DROP COLUMN [컬럼 이름]
- ALTER TABLE students DROP COLUMN age;

# DML : 데이터 조작어

## SELECT

- 테이블에서 데이터를 조회한다.
- SELECT [컬럼] FROM [테이블] WHERE [조건]
- SELECT name FROM students WHERE age > 20;
- SELECT 파일 따로 정리 예정.

## INSERT

- 테이블에 새로운 데이터를 삽입한다.
- INSERT INTO [테이블] (컬럼1, 컬럼2) VALUES (값1, 값2)
- INSERT INTO students (name, age) VALUES ('Bob', 22);

## UPDATE

- 기존 데이터를 수정한다.
- UPDATE [테이블] SET [컬럼 = 새 값] WHERE [조건]
- UPDATE students SET age = 23 WHERE name = 'Bob';

## DELETE

- 테이블에서 데이터를 삭제한다.
- DELETE FROM [테이블] WHERE [조건]
- DELETE FROM students WHERE name = 'Bob';


# JOIN
- 두개의 테이블의 정보를 한번에 보기위해 사용하는 연결어 g
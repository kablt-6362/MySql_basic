USE world;

SELECT*FROM country;

SELECT COUNT(*) AS 총국가수 FROM country;

SELECT COUNT(LifeExpectancy) FROM country;

SELECT SUM(Population) FROM country WHERE Continent = 'Asia' ;

SELECT distinct continent FROM country; -- 중복제거 
SELECT COUNT(distinct continent) FROM country; -- continebt의 종류 개수 

SELECT Population FROM country;
SELECT SUM(Population) FROM country; 
-- Asia 국가의 인구 수를 다 합친 값을 보여줌 
SELECT SUM(Population) AS 아시아_인구수 FROM country WHERE Continent = 'Asia';

SELECT SUM(Population) AS 인구1억 FROM country 
WHERE Population >= 100000000;

SELECT  ROUND(SUM(SurfaceArea)/10000,2) FROM country; -- 숫자함수는 연산이 가능하다  ROUND: 소수 몇번쨰 자리까지표시

SELECT AVG(Population) FROM country;
SELECT AVG(Population) FROM country
WHERE Continent = 'Asia';

SELECT*FROM country
WHERE Population = (SELECT MAX(Population) FROM country);--  쿼리문의 실행 순서는 ()안이 제일먼저 실행된다.
SELECT MAX(Population) FROM country; -- 해당 쿼리문 특정 숫자를 반환한다. 그러므로 WHERE에 조건의 값으로 ()을 통해 사용할수 있다. 

SELECT 
COUNT(*),
AVG(Population),
SUM(Population),
MAX(Population),
MIN(Population)
 FROM country;--   하나의 쿼리에 여러 계산값을 사용할수 있다
 
 SELECt LifeExpectancy FROM country;
 SELECT AVG(LifeExpectancy) FROM country;-- 평균을 계산할떄 NULL값인 나라를 제외 했다. 
 SELECT COALESCE(LifeExpectancy,66) FROM country;-- 해당 속성의 값이 NULL이라면, 뒤의 숫자 값으로 대체한다. 
 SELECT COALESCE(LifeExpectancy,0) FROM country;
 SELECT AVG(COALESCE(LifeExpectancy,0)) FROM country;  -- NUll값인 나라에 값으로 0을 넣고 평균을 계산했다.alter
 
 
 USE sakila;
 -- 전체 영화 개수
 SELECT COUNT(*) FROM film;
-- 등급(rating)이 'PG'인 영화 개수
SELECT COUNT(rating) FROM film WHERE rating='PG';
-- 서로 다른 등급(rating)의 개수
SELECT COUNT(DISTINCT(rating)) FROM film;
SELECt DISTINCT(rating) FROM film;
-- 모든 영화의 대여료(rental_rate) 합계
SELECT SUM(rental_rate) FROM film;
-- 모든 영화의 평균 대여료 (소수점 둘째 자리)
SELECT ROUND(AVG(rental_rate),2) FROM film;
-- 등급이 'R'인 영화의 평균 대여료
SELECT AVG(rental_rate) FROM film WHERE rating ='R';
-- 가장 비싼 대여료와 해당 영화 제목
SELECT title,rental_rate FROM film WHERE rental_rate = (SELECT MAX(rental_rate) FROM film);--  집계 함수와 일반 컬럼을 같이 사용해서 생긴 오류
-- 가장 긴 상영 시간(length)과 해당 영화 제목
SELECT title FROM film WHERE length =(SELECT MAX(length) FROM film);
-- 가장 짧은 상영 시간과 해당 영화 제목
SELECT title FROM film WHERE length =(SELECT MIN(length) FROM film);
-- film 테이블의 다음 통계를 한 번에 조회하세요 
-- 		전체 영화 수, 총 대여료 합계, 평균 대여료, 최고 대여료, 최저 대여료, 평균 상영 시간
SELECT COUNT(*),
SUM(rental_rate),  -- AVG(COALESCE(replacement_cost,0)) 평균값을 구하는중 입력값이 NULL인 행이 있다면 해당 값을 0으로 계산
AVG(rental_rate),
MAX(rental_rate),
MIN(rental_rate),
AVG(length)
FROM film;
-- MYSQL 집계  
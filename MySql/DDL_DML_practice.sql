use world;

SELECT*FROM country WHERE Code='AFG';

SELEct*FROM country WHERE name='South Korea';
SELECT*FROM country WHERE Continent= 'Asia';

SELECT*FROM country WHERE LifeExpectancy >=80;

SELECT*FROM country WHERE GNP <=10000;

SELECT*FROM country WHERE Continent ='Asia' AND POpulation >=100000000;

SELECT*FROM country WHERE Continent ='Europe'	OR Continent='North America';

SELECT*FROM country WHERE Continent != 'Asia';

SELECT*FROM country WHERE NOT Continent ='Asia';

SELECT*FROM country WHERE LifeExpectancy >=70 AND Lifeexpectancy <=80; 

SELECT*FROM country WHERE LifeExpectancy BEtWEEN 70 AND 80;

SELECT*FROM country WHERE COntinent IN ('Asia', 'Europe');

SELECT Name,Population FROM country WHERE Population >=50000000 ORDER BY Population DESC;

SELECT*FROM country WHERE NAME LIke 'south%';

SELECT*FROM country WHERE NAME Like '%States%';

SELECt*FROM country WHERE NAME Like '_____';
SELECT*FROM country WHERE NAme Like '%Land';

SELECT*FROM country;
SELECT*FROM country WHERE GNPOld IS NULL;
SELECT*FROM country WHERE IndepYear IS NOT NULL;

--
USE sakila; 
SELECT*FROM film;
-- 대여료(`rental_rate`)가 4달러 이상인 영화의 제목과 대여료 조회
SELECT title,rental_rate From film WHERE rental_rate >= 4;
-- 상영시간(`length`)이 120분 미만인 영화 조회
SELECT title,length FROM film WHERE length <120; 
-- 등급(`rating`)이 'PG-13'인 영화 조회
SELECT title FROM film WHERE rating ='PG-13';
-- 등급이 'PG'이고 대여료가 3달러 이상인 영화
SELECT title,rating AS 등급, rental_rate AS 대여료 FROM film WHERE rating ='PG' AND rental_rate >3;
-- 등급이 'G' 또는 'PG'인 영화
SELECT title,rating FROM film WHERE rating ='G' OR 'PG';
-- 상영시간이 60분 미만이거나 180분 이상인 영화
SELECT title,length FROM film WHERE length < 60 OR length >= 180;
-- 제목에 'LOVE'가 포함된 영화 조회
SELECT title FROM film WHERE title LIKE '%LOVE%';
-- 제목이 'THE'로 시작하는 영화 조회
SELECT title FROM film WHERE title LIKE 'THE%';
-- 배우 성(`last_name`)이 'SON'으로 끝나는 배우 조회
SELECt last_name FROM actor WHERE last_name LIKE '%SON';
-- 등급이 'PG-13'인 영화 중에서 대여료가 2.99달러 이상 4.99달러 이하이고, 상영시간이 90분 이상인 영화
SELECT title,rental_rate,length FROM film WHERE rental_rate >= 2.99 AND rental_rate <=4.99 AND length >=90;
SELECT title,rental_rate,length FROM film WHERE rental_rate BETWEEN 2.99 AND 4.99 AND length >=90; 

-- 1. 대여 기간(rental_duration)이 7일이고 등급(rating)이 'NC-17'인 영화의 제목(title)과 교체 비용(replacement_cost)을 조회하세요.
SELECT rental_duration,rating,title,replacement_cost FROM film WHERE rental_duration = 7 AND rating ='NC-17';
-- 2. 상영 시간(length)이 가장 긴 영화 10개의 제목과 상영 시간을 내림차순으로 조회하세요.
SELECT title,length FROM film WHERE length ORDER BY length DESC LIMIT 10;
-- 3. 대여료(rental_rate)가 2.99달러이거나 4.99달러인 영화 중, 개봉 연도(release_year)가 2006년인 영화의 제목과 대여료를 조회하세요.
SELECT title,replacement_cost FROM film WHERE rental_rate = 2.99 OR 4.99 AND release_year = 2006; 
-- 4. 영화 제목(title)의 글자 수가 10자 이상인 영화의 제목과 길이를 조회하세요.length 상연 시간 = 길이?로 표현 문제가 잘못됨
SELECT title,length FROM film WHERE length >=10;
-- 5. 영화 설명(description)이 'Science'로 시작하는 영화의 제목을 조회하세요.

-- 6. 특별 기능(special_features)에 'Deleted Scenes'가 포함된 영화의 제목과 특별 기능을 조회하세요.

-- 7. 영화의 등급(rating)별로 평균 대여료(rental_rate)와 총 영화 수(COUNT)를 조회하세요.

-- 8. 대여료(rental_rate)가 1달러 미만이거나 교체 비용(replacement_cost)이 20달러 초과인 영화의 제목을 조회하세요.

-- 9. 언어 ID(language_id)가 1인 영화 중에서, 상영 시간(length)이 150분 이상인 영화의 제목을 대여료가 낮은 순으로 조회하세요.

-- 10. 등급(rating)이 'G'인 영화 중에서 대여 기간(rental_duration)이 3일에서 5일 사이인 영화의 제목과 대여 기간을 조회하세요.


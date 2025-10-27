-- join 
use world;

SELECT*FROM city WHERE CountryCode ='KOR';
SELECT*FROM country WHERE Code ='KOR';

-- 줄여쓰기 
SELECT
	ci.name,
    co.name,
    co.Continent,
    ci.population AS 도시인구,
    co.population AS 국가인구,
	ci.population/co.population AS 도시인구비율율
FROM city ci INNER JOIN country co
ON ci.Countrycode = co.code
WHERE co.name ='South Korea'
;

SELECT 
	co.NAME,
    COUNT(*)
FROM city ci INNER JOIN country co
ON ci.countrycode = co.code
GROUP BY co.NAME
ORDER BY COUNT(*) DESC;


SELECt 
	co.continent,
    COUNT(*),
    AVG(ci.population)
FROM city ci INNER JOIN country co
ON ci.countrycode = co.code
GROUP BY co.continent;

-- 교집합 잘됬는지 검증 오류
  SELECT 
 -- COUNT(DISTINCET co.Code) AS 전체국가수_join,
  (SELECT COUNT(*) FROM country) AS 전체국가수_country
 FROM city ci INNER JOIN country co
 ON ci.countrycode = co.Code;

SELECT
	*
FROM country co LEFT JOIN city ci
ON co.Code = ci.COuntryCode;

USE world;

SELECT 
	c1.NAME,
    c2.NAME
FROM city c1 INNER JOIN city c2
ON c1.countrycode = c2.countrycode
-- 중복방지 
WHERE c1.countryCode = 'KOR';

-- 다중 JOIN 각 테이블의 속성값을 보고 어디서부터 붙여진건기 알아봐야 어떻게 굴러가는지 알거같다
SELECT
	*
FROM country co INNER JOIN city ci ON co.Code = ci.countryCode
				INNER JOIN countrylanguage cl ON ci.countryCode = cl.countryCode;
               
USE sakila;
-- 영화(`film`)와 언어(`language`) 테이블을 조인하여 다음을 조회하세요:
-- - 영화 제목 (`film.title`), 언어 이름 (`language.name`)
SELECT
	fi.title,
    la.name
FROM film fi INNER JOIN language la
ON fi.language_id = la.language_id;
SELECT*FROM language;
SELECT*FROM film;
-- 영화와 카테고리를 조인하여 다음을 조회하세요:
-- - 영화 제목, 카테고리 이름, 대여료
SELECT*FROM category;
SELECT*FROM film;
SELECT*FROM film_category;
SELECT 
fi.title,
ca.name,
fi.rental_rate
FROM film fi INNER JOIN film_category fc
ON fi.film_id = fc.film_id
INNER JOIN category ca
ON fc.category_id = ca.category_id;

-- 모든 고객(`customer`)과 그들의 대여 내역(`rental`)을 조회하세요.
-- - 고객 이름 (first_name, last_name), 대여 ID (rental_id), 대여 날짜 (rental_date)
SELECT*FROM customer;
SELECT*FROM rental;
SELECT
cu.first_name,
cu.last_name,
re.rental_id,
re.rental_date
FROM customer cu LEFT JOIN rental re -- 대여 내역이 없는 고객도 포함한 모든 고객이기에 LEFT사용
ON cu.customer_id = re.customer_id; 
-- 고객별 대여 횟수를 조회하세요. (대여 횟수 0인 고객도 포함)
-- - 고객 이름, 대여 횟수, 대여 횟수가 많은 순서
SELECT
	cu.last_name,
    cu.customer_id,
    SUM(CASE re.customer_id 
		WHEN re.customer_id THEN 1
        ELSE 0
    END) AS 대여횟수,
    COUNT(*)
FROM customer cu LEFT JOIN rental re
ON cu.customer_id = re.customer_id
GROUP BY cu.customer_id
ORDER BY COUNT(*) DESC;
SELECT*FROM rental;
-- 같은 상영 시간(`length`)을 가진 영화 쌍을 찾으세요.
-- - 영화1 제목, 영화2 제목, 상영 시간, 상위 10개
USE sakila;

SELECT
 f1.title,
 f2.title,
 f1.length
FROM film f1 INNER JOIN film f2
ON f1.length = f2.length
ORDER BY f1.length DESC
LIMIT 10;

SELECT
f1.title,
f2.title
FROM film f1 INNER JOIN film f2
ON f1.length = f2.length;

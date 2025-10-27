-- SubQuery 
USE world;

-- 서울 인구수 
SELECT Population FROM city WHERE Name = 'SEOUL';

-- 서울 인구보다 많은 도시
SELECT
*
FROM city
WHERE Population > (SELECT Population FROM city WHERE Name = 'SEOUL');

SELECT
 NAME,Population
FROM country
WHERE Population > (SELECT AVG(Population) FROM country)
ORDER BY population DESC;

SELECT
 code
FROM country WHERE Continent = 'Asoa';

SELECT
	NAME,countrycode,population
FROM city
WHERE COuntryCode IN(SELECT
 code
FROM country WHERE Continent ='Asia');

-- 도시 테이블에서 중복되지않은 countrycode값을 보여줌 
SELECT
DIStiNCt CountryCode FROM city;

-- 도시 중 countrycode가 없는 곳 데이터 뽑는거 NOT IN () 사용 
SELECT
*
FROM country
WHERE Code NOt in (SELECT
DIStiNCt CountryCode FROM city);

-- join과 큰차이없다. 사용하고 있는 테이블에 필요한 정보가 담긴 테이블을 끌어와 사용하는것 뿐
SELECT
*
FROM(
	SELECT Continent,COUNT(*) AS co_count
    FROM country 
    GROUP BY continent
 ) AS continent_table
 WHERE co_count >40;

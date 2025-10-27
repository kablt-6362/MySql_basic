--  CASE(WHEN THEN ELSE) END
USE world;

SELECT Name,Continent,
CASE Continent				-- case ~ when whten, else ~ end 는 값을 만두는 함수 
  WHEN 'Asia' THEN '아시아'
  WHEN 'EUrope' THEN '유럽'
  ELSE 'etc'
END AS 한글번역				-- 여기까지가 하나 
FROM country;

SELECT Name,
Population,
CASE 
	WHEN Population>=100000000 THEN '큰국가'
    WHEN Population>= 50000000 THEN '중간국가'
    ELSE '작은국가'
END
FROM country;

SELECT
NAME, Population, GNP,
	CASE
		WHEN (GNP/Population) >=0.02 THEN '선진국'
		ELSE '선진국 아님'
    END 
FROM country;

SELECT 
	Name,Continent,Population
FROM country
WHERE Population >= 
CASE Continent
	WHEN 'Asia'THEN 50000000
    WHEN 'Europe' THEN 30000000
    ELSE 10000000
END;

SELECT 
	Name,Continent,Population
FROM country
ORDER By 
	CASE Continent
		WHEN 'Asia' THEN Population
        WHEN 'Europe' THEN GNP
        ELSE Population
    END;
    
SELECT 
	Continent,COUNT(*),
    SUM(CASE WHEN Population>=50000000 THEN 1 ELSE 0  END) -- 조건부 집계 
FROM country
GROUP BY Continent;	
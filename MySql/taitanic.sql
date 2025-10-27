USE temp;

SELECT*FROM train;

-- 1-1 상위 5행 조회
SELECT*FROM train LIMIT 5;
-- 1-2 전체 행 수 조회 
SELECT COUNT(*) AS row_count FROM train;
-- 1-3 cain 결측지(null) 개수
SELECT Cabin,SUM(CASE WHEN Cabin = '' THEN 1 ELSE 0 END) FROM train GROUP BY Cabin;
SELECT Cabin FROM train GROUP BY Cabin;
-- 1-4 요금 기초 통계
SELECT MAX(fare),MIN(fare),AVG(fare) FROM train;
-- 2-1 1등석 승객 조회
SELECT name,ticket,fare FROM train WHERE pclass =1 ; 
-- 2-2 세르부르 항구 탑승자 조히
SELECT*FROM train WHERE embarked = 'C';
-- 2-3 30세 미만 생존자 조회
SELECT name,age,sex FROM train WHERE age<30 AND Survived  =1;
-- 2-4 요금이 비싼 순서로 정렬
SELECT name,pclass,fare FROM train ORDER BY fare DESC;
-- 2-5
SELECT name,age,fare FROM train WHERE sex = 'female' AND pclass = 1 ORDER BY age ASC; 
-- 3-1
SELECT COUNT(*) FROM train WHERE survived =1; -- 생존율 : 살아남은사람 수 / 총 승객 수
SELECT ROUND(AVG(Survived)*100,2) FROM train;
--  3-1 생존 여부별 승객 수?
SELECT COUNT(*) FROM train WHERE Survived =1 AND pclass=1;
SELECT COUNT(*) FROM train WHERE SUrvived =1 AND pclass=2;
SELECT COUNT(*) FROM train WHERE Survived =1 AND pclass=3; -- GROUP BY 생각을 못했어 

SELECT Pclass,COUNT(*) FROM train WHERE Survived=1  GROUP BY Pclass;

-- 3-2
SELECT SEX,COUNT(*),SUM(Survived) AS 생존자, TRUNCATE(SUM(Survived)/COUNT(*),2) AS 생존율 
FROM train GROUP BY SEX
ORDER BY 생존율 DESC; 
SELECT COUNT(*) FROM train;

-- 3-3 
SELECT pclass,SUM(Survived)/COUNT(*) AS 생존율 FROM train GROUP BY pclass
ORDER BY Pclass ; 
 -- 
SELECT pclass,AVG(fare),MIN(fare),MAX(fare) FROM train GROUP BY pclass;
-- 3-4
SELECT embarked,pclass,COUNT(*) FROM train GROUP BY embarked, pclass
HAVING embarked !=''
 ORDER BY embarked, pclass; 
SELECT COUNT(*) FROM train WHERE embarked=''; 

 -- 3-5
 SELECT pclass,sex,COUNT(*),SUM(Survived), SUM(Survived)/COUNT(*) AS 생존율,AVG(Survived)  FROM train GROUP BY pclass,sex ORDER BY pclass,sex;
-- 3-6
SELECT
 CASE 
	WHEN sibsp+parch=0 THEN '혼자' ELSE '가족'
 END AS Family_Status,
SUM(1+sibsp+parch),
COUNt(*),
AVG(Survived) 
FROM train 
GROUP BY Family_Status;

-- 2
SELECT
COUNT(*),
AVG(Survived)
FROM train
WHERE sibsp>0 OR parch>0;

-- 3-7 select과from 사이에 그룹으로 묶을 단위인 (1+sibsp+parch)를 만들고 group by의 기준으로 사용하였다
-- 처음 내생각: group by에 바로 (1+sibsp+parch)를 넣었고 볼 column명으로 (1+s+p)와 sibsp,parch를 넣음
-- 위와 같이 컬럼명을 넣을 경우 오류가 발생. sibsp와parch는 볼수 없는 컬럼. < 찾아보기  
SELECT
(1+sibsp+parch) AS 가족수,
COUNT(*),
AVG(Survived)
FROM train
GROUP BY 가족수
ORDER BY 가족수;

-- 4-1
SELECT
CASE
	WHEN age<18 THEN 'CHild'
    WHEN age>=18 AND age<60 THEN 'Adult'
    ELSE 'Seniot' 
END AS age_group,
COUNT(*),
AVG(Survived)
FROM train
GROUP BY age_group;
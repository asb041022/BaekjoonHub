-- 코드를 입력하세요
SELECT RI.REST_ID, RI.REST_NAME, RI.FOOD_TYPE, RI.FAVORITES, RI.ADDRESS,
    ROUND(AVG(RR.REVIEW_SCORE),2) AS SCORE
FROM REST_INFO RI
    JOIN REST_REVIEW RR ON RI.REST_ID=RR.REST_ID
WHERE ADDRESS LIKE '서울%'
GROUP BY RI.REST_ID
ORDER BY SCORE DESC, RI.FAVORITES DESC;

/*
GROUP BY: 같은 값끼리 그룹으로 묶어, AVG/COUNT등과 같은 집계 함수를 그룹별로 계산할 때 사용
-- SELECT 절에는 GROUP BY에 명시한 컬럼이나 집계 함수만 올 수 있음
-- WHERE > 조건에 맞는 데이터를 먼저 필터링
-- GROUP BY > 필터링된 데이터들을 기준, 컬럼별로 묶어서 통계 계산
*/
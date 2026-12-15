-- 코드를 입력하세요
SELECT USER_ID, PRODUCT_ID
FROM ONLINE_SALE
GROUP BY USER_ID, PRODUCT_ID
HAVING COUNT(*) >= 2
ORDER BY USER_ID, PRODUCT_ID DESC;
/*
1. GROUP BY : 지정한 컬럼 값이 같은 행들을 하나의 그룹으로 묶어 통계를 낼 때 사용
   - GROUP BY USER_ID, PRODUCT_ID > '회원+상품' 조합으로 묶음
2. HAVING (그 그룹의 조건): GROUP BY로 묶인 '그룹' 자체에 조건을 걸어 걸러낼 때 사용 (집계 함수 사용 O)
   - HAVING COUNT(*) >= 2 > 묶인 그룹의 데이터 개수가 2개 이상인 경우만 남김
3. 왜 HAVING?
    - WHERE: 그룹화 전에 원래 테이블의 개별 행을 필터링 (집계 함수 불가)
    - HAVING: 그룹화 후에 묶인 그룹의 결과값을 필터링 (집계 함수 가능)
*/
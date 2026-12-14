-- 코드를 입력하세요
SELECT PT_NAME, PT_NO, GEND_CD, AGE,
COALESCE (TLNO, 'NONE') AS TLNO
FROM PATIENT
WHERE AGE<=12 AND GEND_CD = 'w'
ORDER BY AGE DESC, PT_NAME;

/*
COALESCE(컬럼명, 값) AS 새컬럼명 : 컬럼에 NULL값이 있으면 값으로 바꾸고 새컬럼명으로 출력해줘
*/


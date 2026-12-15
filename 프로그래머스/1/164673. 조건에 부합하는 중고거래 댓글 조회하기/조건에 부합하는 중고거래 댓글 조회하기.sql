-- 코드를 입력하세요
SELECT UGB.TITLE, UGB.BOARD_ID, UGR.REPLY_ID, UGR.WRITER_ID, UGR.CONTENTS, UGR.CREATED_DATE
FROM USED_GOODS_BOARD UGB
    JOIN USED_GOODS_REPLY UGR
    ON UGB.BOARD_ID = UGR.BOARD_ID
WHERE UGB.CREATED_DATE LIKE '2022-10-__'
ORDER BY UGR.CREATED_DATE, UGB.TITLE;

/*
1. JOIN ON 함수 사용
2. LIKE : 일부 글자만 맞거나 특정 규칙을 따르는 데이터를 유연하게 찾을 때
- 함께 쓰는 와일드 카드
    1. % : 0개 이상의 모든 문자, 글자 수에 제한 X
    2. _ : 정확히 1개의 문자, 자리수 맞출때
    EX) '2022-10-%' > 2022-10-10 14:30:00 / 2022-10-11 모두 O
        '2022-10-__' > 2022-10-05 O, 2022-10-5 / 2022-10-05 16:20:12 모두 X
    
*/
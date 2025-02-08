-- @testpoint: Regress, Function, SQL_Join, LATERAL 引用在 PlaceHolderVar 中
-- @owner: sunhuiying 
--step1: 创建临时表 int8_tbl 和 int4_tbl；expect: 成功
CREATE TEMP TABLE int8_tbl (q1 BIGINT, q2 BIGINT);
CREATE TEMP TABLE int4_tbl (f1 INT);

--step2: 插入数据；expect: 成功
INSERT INTO int8_tbl VALUES (-4567890123456789, NULL), (123, NULL), (456, NULL), (4567890123456789, 1);
INSERT INTO int4_tbl VALUES (0), (123), (44), (2);

--step3: 查询数据；expect: 返回多行
SELECT * 
FROM int8_tbl a 
LEFT JOIN LATERAL (
    SELECT b.q1 AS bq1, c.q1 AS cq1, LEAST(a.q1, b.q1, c.q1)
    FROM int8_tbl b 
    CROSS JOIN int8_tbl c
) ss 
ON a.q2 = ss.bq1;

--step4: 清理临时表；expect: 成功
DROP TABLE int8_tbl;
DROP TABLE int4_tbl;
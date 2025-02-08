-- @testpoint: Regress, Function, SQL_Join, Lateral 引用导致 Join 条件出现在真实语义级别以下
-- @owner: sunhuiying

-- Step 1: 创建临时表 int8_tbl 和 int4_tbl
CREATE TEMP TABLE int8_tbl (q1 BIGINT, q2 BIGINT);
CREATE TEMP TABLE int4_tbl (f1 INT);

-- Step 2: 插入数据
INSERT INTO int8_tbl VALUES (-4567890123456789, NULL), (123, NULL), (456, NULL), (4567890123456789, 1);
INSERT INTO int4_tbl VALUES (0), (123), (44), (2);

-- Step 3: 查询数据
SELECT *
FROM int8_tbl a
         LEFT JOIN LATERAL (
    SELECT b.q1 AS bq1, c.q2 AS cq2
    FROM int8_tbl b
             LEFT JOIN int8_tbl c ON (b.q1 = c.q1 AND a.q1 = c.q2)
    ) ss
                   ON a.q2 = ss.bq1;

-- Step 4: 清理临时表
DROP TABLE int8_tbl;
DROP TABLE int4_tbl;
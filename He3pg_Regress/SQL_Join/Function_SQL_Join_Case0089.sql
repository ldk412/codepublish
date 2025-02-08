-- @testpoint: Regress, Function, SQL_Join, LATERAL 注入奇怪的外连接条件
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
         JOIN LATERAL (
    SELECT a.q1, a.q2 FROM int4_tbl y WHERE y.f1 = a.q2
    ) ss ON true
ORDER BY a.q1, a.q2, ss.q1;

-- Step 4: 清理临时表
DROP TABLE int8_tbl;
DROP TABLE int4_tbl;
-- @testpoint: Regress, Function, SQL_Join, LEFT JOIN 和 COALESCE 测试
-- @owner: sunhuiying

-- Step 1: 创建临时表 tenk1 和 int8_tbl
CREATE TEMP TABLE tenk1 (unique1 INT, unique2 INT, thousand INT, ten INT, hundred INT);
CREATE TEMP TABLE int8_tbl (q1 BIGINT, q2 BIGINT);

-- Step 2: 插入测试数据
INSERT INTO tenk1 VALUES (1, 2, 1000, 10, 100), (2, 3, 2000, 20, 200), (3, 4, 3000, 30, 300);
INSERT INTO int8_tbl VALUES (120, 2), (121, 3);

-- Step 3: 查询数据
SELECT *
FROM (
         SELECT
             COALESCE(ten.unique1, -1) AS unique1,
             int8_tbl.q1,
             COALESCE(ten.unique1, -1) + int8_tbl.q1 AS fault
         FROM int8_tbl
                  LEFT JOIN tenk1 AS ten ON int8_tbl.q2 = ten.unique2
     ) ss
WHERE fault = 122
ORDER BY fault;

-- Step 4: 清理临时表
DROP TABLE tenk1;
DROP TABLE int8_tbl;
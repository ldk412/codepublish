-- @testpoint: Regress, Function, SQL_Join, 全文连接嵌套在左连接下的测试
-- @owner: sunhuiying

-- Step 1: 创建临时表 tenk1 和 int8_tbl
CREATE TEMP TABLE tenk1 (
                            unique1 INT PRIMARY KEY,
                            unique2 INT,
                            thousand INT,
                            ten INT,
                            hundred INT,
                            twothousand INT
);
CREATE TEMP TABLE int8_tbl (
                               q1 BIGINT PRIMARY KEY,
                               q2 BIGINT
);

-- Step 2: 插入数据
INSERT INTO tenk1 VALUES (1, 2838, 1000, 10, 100, 44);
INSERT INTO int8_tbl
SELECT DISTINCT q1, q2
FROM (
         VALUES (123, 456), (123, 456), (456, 789), (456, 789)
     ) AS vals(q1, q2);

-- Step 3: 查询数据
SELECT a.unique1, a.unique2, COALESCE(b.twothousand, a.twothousand)
FROM tenk1 a
         LEFT JOIN tenk1 b ON b.thousand = a.unique1
         LEFT JOIN tenk1 c ON c.unique2 = COALESCE(b.twothousand, a.twothousand)
WHERE a.unique2 < 10 AND COALESCE(b.twothousand, a.twothousand) = 44;

-- Step 4: 查询数据
SELECT xx.id, COALESCE(yy.id) AS yy_id
FROM (SELECT 1 AS id) AS xx
         LEFT JOIN (
    tenk1 AS a1
        FULL JOIN (SELECT 1 AS id) AS yy ON a1.unique1 = yy.id
    ) ON xx.id = COALESCE(yy.id);

-- Step 5: 查询数据
SELECT *
FROM (SELECT 1 AS id) AS xx
         LEFT JOIN (
    tenk1 AS a1
        FULL JOIN (SELECT 1 AS id) AS yy ON a1.unique1 = yy.id
    ) ON xx.id = COALESCE(yy.id);

-- Step 6: 清理临时表
DROP TABLE tenk1;
DROP TABLE int8_tbl;
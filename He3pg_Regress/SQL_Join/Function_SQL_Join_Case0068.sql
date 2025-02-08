-- @testpoint: Regress, Function, SQL_Join, 星形架构优化测试
-- @owner: sunhuiying

-- Step 1: 创建临时表 tenk1、int8_tbl 和 int4_tbl
CREATE TEMP TABLE tenk1 (unique1 INT, unique2 INT, thousand INT, tenthous INT, hundred INT, fivethous INT);
CREATE TEMP TABLE int8_tbl (q1 BIGINT, q2 BIGINT);
CREATE TEMP TABLE int4_tbl (f1 INT);

-- Step 2: 插入测试数据
INSERT INTO tenk1 (unique1, unique2, thousand, tenthous, hundred, fivethous) VALUES (1, 2, 1000, 10000, 100, 5000);
INSERT INTO int8_tbl VALUES (1, 2), (3, 4);
INSERT INTO int4_tbl VALUES (0), (1);

-- Step 3: 查询数据
SELECT ss1.d1
FROM tenk1 AS t1
         INNER JOIN tenk1 AS t2 ON t1.tenthous = t2.tenthous
         INNER JOIN int8_tbl AS i8 ON t1.unique1 = i8.q1
         LEFT JOIN int4_tbl AS i4 ON i8.q1 = i4.f1
         INNER JOIN (
    SELECT 64::INT AS d1
    FROM tenk1 t3,
         LATERAL (SELECT ABS(t3.unique1) + RANDOM()) ss0(x)
    WHERE t3.fivethous < 0
) AS ss1 ON i4.f1 = ss1.d1 AND ss1.d1 = ss1.d1
WHERE t1.unique1 < i4.f1;

-- Step 4: 清理临时表
DROP TABLE tenk1;
DROP TABLE int8_tbl;
DROP TABLE int4_tbl;
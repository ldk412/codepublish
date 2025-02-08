-- @testpoint: Regress, Function, SQL_Join, 星形架构查询测试
-- @owner: sunhuiying

-- Step 1: 创建临时表 tenk1、int8_tbl 和 int4_tbl
CREATE TEMP TABLE tenk1 (unique1 INT, unique2 INT, thousand INT, tenthous INT, hundred INT, stringu1 TEXT, stringu2 TEXT);
CREATE TEMP TABLE int8_tbl (q1 BIGINT, q2 BIGINT);
CREATE TEMP TABLE int4_tbl (f1 INT);

-- Step 2: 插入测试数据
INSERT INTO tenk1 (unique1, unique2, thousand, tenthous, hundred, stringu1, stringu2) VALUES
    (1, 2, 1000, 10000, 100, 'test1', 'test2');
INSERT INTO int8_tbl VALUES (1, 2), (3, 4);
INSERT INTO int4_tbl VALUES (0), (1);

-- Step 3: 查询数据
SELECT t1.unique2, t1.thousand, t2.unique1, t2.hundred
FROM tenk1 t1
         INNER JOIN int4_tbl i1 ON t1.unique2 = i1.f1
         LEFT JOIN (
    SELECT v1.x2 AS x2, v2.y1 AS y1, 11 AS d1
    FROM (VALUES(1,0)) v1(x1,x2)
             LEFT JOIN (VALUES(3,1)) v2(y1,y2) ON v1.x1 = v2.y2
) subq1 ON i1.f1 = subq1.x2
         LEFT JOIN tenk1 t2 ON subq1.y1 = t2.unique1
WHERE t1.unique2 < 42 AND t1.stringu1 > t2.stringu2;

-- Step 4: 清理临时表
DROP TABLE tenk1;
DROP TABLE int8_tbl;
DROP TABLE int4_tbl;
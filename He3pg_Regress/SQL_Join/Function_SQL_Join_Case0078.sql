-- @testpoint: Regress, Function, SQL_Join, 横向引用导致的连接顺序测试
-- @owner: sunhuiying

-- Step 1: 创建临时表 tenk1、int8_tbl、text_tbl 和 int4_tbl
CREATE TEMP TABLE tenk1 (unique1 INT, unique2 INT, thousand INT, ten INT, hundred INT);
CREATE TEMP TABLE int8_tbl (q1 BIGINT, q2 BIGINT);
CREATE TEMP TABLE text_tbl (f1 TEXT);
CREATE TEMP TABLE int4_tbl (f1 INT);

-- Step 2: 插入测试数据
INSERT INTO tenk1 VALUES (1, 2, 1000, 10, 100), (2, 3, 2000, 20, 200), (3, 4, 3000, 30, 300);
INSERT INTO int8_tbl VALUES (1, 44), (2, 45), (3, 46);
INSERT INTO text_tbl VALUES ('doh!'), ('hi de ho neighbor');
INSERT INTO int4_tbl VALUES (0), (1);

-- Step 3: 查询数据；expect: 返回 1 行
SELECT *
FROM text_tbl t1
         LEFT JOIN int8_tbl i8 ON i8.q2 = 123,
     LATERAL (SELECT i8.q1, t2.f1 FROM text_tbl t2 LIMIT 1) AS ss
WHERE t1.f1 = ss.f1;

-- Step 4: 查询数据；expect: 返回 1 行
SELECT *
FROM text_tbl t1
         LEFT JOIN int8_tbl i8 ON i8.q2 = 123,
     LATERAL (SELECT i8.q1, t2.f1 FROM text_tbl t2 LIMIT 1) AS ss1,
     LATERAL (SELECT ss1.* FROM text_tbl t3 LIMIT 1) AS ss2
WHERE t1.f1 = ss2.f1;

-- Step 5: 查询数据；expect: 返回 0 行
SELECT 1
FROM text_tbl AS tt1
         INNER JOIN text_tbl AS tt2 ON (tt1.f1 = 'foo')
         LEFT JOIN text_tbl AS tt3 ON (tt3.f1 = 'foo')
         LEFT JOIN text_tbl AS tt4 ON (tt3.f1 = tt4.f1),
     LATERAL (SELECT tt4.f1 AS c0 FROM text_tbl AS tt5 LIMIT 1) AS ss1
WHERE tt1.f1 = ss1.c0;

-- Step 6: 查询数据；expect: 返回 0 行
SELECT ss2.*
FROM int4_tbl i41
         LEFT JOIN (
    SELECT i42.f1 AS c1, i43.f1 AS c2, 42 AS c3
    FROM int4_tbl i42, int4_tbl i43
) ss1
                   ON i41.f1 = ss1.c1
         LEFT JOIN int8_tbl i8 ON i8.q1 = ss1.c2,
     LATERAL (SELECT i41.*, i8.*, ss1.* FROM text_tbl LIMIT 1) ss2
WHERE ss1.c2 = 0;

-- Step 7: 清理临时表；expect: 成功
DROP TABLE tenk1;
DROP TABLE int8_tbl;
DROP TABLE text_tbl;
DROP TABLE int4_tbl;
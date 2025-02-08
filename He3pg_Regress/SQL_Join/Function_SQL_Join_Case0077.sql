-- @testpoint: Regress, Function, SQL_Join, 嵌套外连接中的退化连接条件测试
-- @owner: sunhuiying 
--step1: 创建临时表 tenk1、int8_tbl、int4_tbl 和 text_tbl；expect: 成功
CREATE TEMP TABLE tenk1 (unique1 INT, unique2 INT, thousand INT, ten INT, hundred INT);
CREATE TEMP TABLE int8_tbl (q1 BIGINT, q2 BIGINT);
CREATE TEMP TABLE int4_tbl (f1 INT);
CREATE TEMP TABLE text_tbl (f1 TEXT);

--step2: 插入数据；expect: 成功
INSERT INTO tenk1 VALUES (1, 2, 1000, 10, 100), (2, 3, 2000, 20, 200), (3, 4, 3000, 30, 300);
INSERT INTO int8_tbl VALUES (1, 44), (2, 45), (3, 46);
INSERT INTO int4_tbl VALUES (0), (123), (44);
INSERT INTO text_tbl VALUES ('doh!'), ('hi de ho neighbor');

--step3: 查询数据；expect: 返回 2 行
SELECT t1.*
FROM text_tbl t1
LEFT JOIN (
    SELECT *, '***'::TEXT AS d1
    FROM int8_tbl i8b1
) b1
LEFT JOIN int8_tbl i8
LEFT JOIN (
    SELECT *, NULL::INT AS d2
    FROM int8_tbl i8b2
) b2
ON (i8.q1 = b2.q1)
ON (b2.d2 = b1.q2)
ON (t1.f1 = b1.d1)
LEFT JOIN int4_tbl i4
ON (i8.q2 = i4.f1);

--step4: 查询数据；expect: 返回 2 行
SELECT t1.*
FROM text_tbl t1
LEFT JOIN (
    SELECT *, '***'::TEXT AS d1
    FROM int8_tbl i8b1
) b1
LEFT JOIN int8_tbl i8
LEFT JOIN (
    SELECT *, NULL::INT AS d2
    FROM int8_tbl i8b2, int4_tbl i4b2
) b2
ON (i8.q1 = b2.q1)
ON (b2.d2 = b1.q2)
ON (t1.f1 = b1.d1)
LEFT JOIN int4_tbl i4
ON (i8.q2 = i4.f1);

--step5: 查询数据；expect: 返回 2 行
SELECT t1.*
FROM text_tbl t1
LEFT JOIN (
    SELECT *, '***'::TEXT AS d1
    FROM int8_tbl i8b1
) b1
LEFT JOIN int8_tbl i8
LEFT JOIN (
    SELECT *, NULL::INT AS d2
    FROM int8_tbl i8b2, int4_tbl i4b2
    WHERE q1 = f1
) b2
ON (i8.q1 = b2.q1)
ON (b2.d2 = b1.q2)
ON (t1.f1 = b1.d1)
LEFT JOIN int4_tbl i4
ON (i8.q2 = i4.f1);

--step6: 查询数据；expect: 返回 2 行
SELECT *
FROM text_tbl t1
INNER JOIN int8_tbl i8 ON i8.q2 = 456
RIGHT JOIN text_tbl t2 ON t1.f1 = 'doh!'
LEFT JOIN int4_tbl i4 ON i8.q1 = i4.f1;

--step7: 清理临时表；expect: 成功
DROP TABLE tenk1;
DROP TABLE int8_tbl;
DROP TABLE int4_tbl;
DROP TABLE text_tbl;
-- @testpoint: Regress, Function, SQL_Join, 另一例带有外连接上的等值条件 (BUG #8591)
-- @owner: sunhuiying 
--step1: 创建、插入、临时表 tenk1、int4_tbl 和 text_tbl；expect: 成功
CREATE TEMP TABLE tenk1 (unique1 INT, unique2 INT, thousand INT, ten INT, hundred INT, twothousand INT);
CREATE TEMP TABLE int8_tbl (q1 BIGINT, q2 BIGINT);
CREATE TEMP TABLE int4_tbl (f1 INT);
CREATE TEMP TABLE text_tbl (f1 TEXT);

--step2: 插入数据；expect: 成功
INSERT INTO tenk1 VALUES (1, 2, 1000, 10, 100, 44), (2, 3, 2000, 20, 200, 45), (3, 4, 3000, 30, 300, 46);
INSERT INTO int8_tbl VALUES (1, 44), (2, 45), (3, 46);
INSERT INTO int4_tbl VALUES (0), (123), (44);
INSERT INTO text_tbl VALUES ('doh!'), ('hi de ho neighbor');

--step3: 查询数据；expect: 返回 0 行
SELECT a.unique1, b.unique1, c.unique1, COALESCE(b.twothousand, a.twothousand)
FROM tenk1 a
LEFT JOIN tenk1 b ON b.thousand = a.unique1
LEFT JOIN tenk1 c ON c.unique2 = COALESCE(b.twothousand, a.twothousand)
WHERE a.unique2 < 10 AND COALESCE(b.twothousand, a.twothousand) = 44;

--step4: 查询数据；expect: 返回 Connection
SELECT foo1.join_key AS foo1_id, foo3.join_key AS foo3_id, bug_field
FROM (VALUES (0), (1)) foo1(join_key)
LEFT JOIN (
    SELECT join_key, bug_field
    FROM (
        SELECT f1 AS join_key, 666 AS bug_field
        FROM int4_tbl i1
    ) foo2
    LEFT JOIN (
        SELECT unique2 AS join_key
        FROM tenk1 i2
    ) ss2
    USING (join_key)
) foo3
USING (join_key);

--step5: 查询数据；expect: 返回 2 行
SELECT foo1.join_key AS foo1_id, foo3.join_key AS foo3_id, bug_field
FROM (VALUES (0), (1)) foo1(join_key)
LEFT JOIN (
    SELECT join_key, bug_field
    FROM (
        SELECT f1 AS join_key, 666 AS bug_field
        FROM int4_tbl i1
    ) foo2
    LEFT JOIN (
        SELECT unique2 AS join_key
        FROM tenk1 i2
    ) ss2
    USING (join_key)
) foo3
USING (join_key);

--step6: 清理临时表；expect: 成功
DROP TABLE tenk1;
DROP TABLE int8_tbl;
DROP TABLE int4_tbl;
DROP TABLE text_tbl;
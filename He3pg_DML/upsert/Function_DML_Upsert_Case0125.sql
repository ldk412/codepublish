-- @owner: opentestcase024
-- @date: 2021/8/3
-- @testpoint: upsert子查询结果行列限制及语法格式限制，不符合要求，合理报错

--创建upeset及子查询表，插入数据
DROP TABLE IF EXISTS t_dml_upsert_sub0125;
CREATE TABLE t_dml_upsert_sub0125 (a INT, b TEXT, c TEXT);
INSERT INTO t_dml_upsert_sub0125 (a, b, c)
SELECT generate_series(1, 10), 'b-' || generate_series(1, 10), 'c-' || generate_series(1, 10);

DROP TABLE IF EXISTS t_dml_upsert_sub0125_01;
CREATE TABLE t_dml_upsert_sub0125_01 (a INT);
INSERT INTO t_dml_upsert_sub0125_01 (a)
SELECT generate_series(1, 10);

DROP TABLE IF EXISTS t_dml_upsert0125;
CREATE TABLE t_dml_upsert0125 (
                                  a INT PRIMARY KEY,
                                  b TEXT,
                                  c TEXT,
                                  d TEXT
);
INSERT INTO t_dml_upsert0125 VALUES (1, '1', '1', '1'), (2, '2', '2', '2'), (3, '3', '3', '3'), (4, '4', '4', '4');

SELECT * FROM t_dml_upsert0125;

-- 子查询没有用 () 引用，修正为正确的语法
INSERT INTO t_dml_upsert0125 (a, b)
VALUES (3, '5')
ON CONFLICT (a)
    DO UPDATE SET (b, c, d) = (SELECT t.a, t.b, t.c FROM t_dml_upsert_sub0125 t WHERE t.a = EXCLUDED.a);

-- 子查询结果行数大于 1，报错 ERROR;expect:ERROR: more than one row returned by a subquery used as an expression
INSERT INTO t_dml_upsert0125 (a, b)
VALUES (2, '5')
ON CONFLICT (a)
    DO UPDATE SET (c, b) = (SELECT b, c FROM t_dml_upsert_sub0125 WHERE a > EXCLUDED.a);

-- 子查询结果行数等于 1，插入成功
INSERT INTO t_dml_upsert0125 (a)
VALUES (2)
ON CONFLICT (a)
    DO UPDATE SET (b, c) = (SELECT b, c FROM t_dml_upsert_sub0125 WHERE a = EXCLUDED.a);

-- 子查询结果行数等于 0;expect:operator does not exist: integer > text
INSERT INTO t_dml_upsert0125 (a, b)
VALUES (1, '11')
ON CONFLICT (a)
    DO UPDATE SET b = (SELECT a FROM t_dml_upsert_sub0125 WHERE a > EXCLUDED.b);

-- 子查询返回列数小于目标列数，报错 ERROR;expect:ERROR: number of columns does not match number of values
INSERT INTO t_dml_upsert0125 (a, b)
VALUES (2, '5')
ON CONFLICT (a)
    DO UPDATE SET (b, c) = (SELECT a FROM t_dml_upsert_sub0125 WHERE a = EXCLUDED.a);

-- 子查询返回列数大于目标列数，报错 ERROR;expect:ERROR: number of columns does not match number of values
INSERT INTO t_dml_upsert0125 (a, b)
VALUES (2, '5')
ON CONFLICT (a)
    DO UPDATE SET (b, c) = (SELECT a, b, c FROM t_dml_upsert_sub0125 WHERE a = EXCLUDED.a);

-- 子查询返回列数等于目标列数，插入成功
INSERT INTO t_dml_upsert0125 (a, b)
VALUES (2, '5')
ON CONFLICT (a)
    DO UPDATE SET (b, c, d) = (SELECT a, b, c FROM t_dml_upsert_sub0125 WHERE a = EXCLUDED.a);

-- 子查询返回列为 *，与目标列数相等，报错（必须对应到具体列）
INSERT INTO t_dml_upsert0125 (a, b)
VALUES (2, '5')
ON CONFLICT (a)
    DO UPDATE SET (b, c, d) = (SELECT * FROM t_dml_upsert_sub0125 WHERE a = EXCLUDED.a);

-- single-set 子查询返回列为 *，与目标列数相等;expect:ERROR: operator does not exist: text * integer
INSERT INTO t_dml_upsert0125 (a, b)
VALUES (2, '2')
ON CONFLICT (a)
    DO UPDATE SET b = (SELECT * FROM t_dml_upsert_sub0125_01 WHERE a = EXCLUDED.b * 2);

SELECT * FROM t_dml_upsert0125;

-- 清理测试数据
DROP TABLE IF EXISTS t_dml_upsert0125;
DROP TABLE IF EXISTS t_dml_upsert_sub0125;
DROP TABLE IF EXISTS t_dml_upsert_sub0125_01;
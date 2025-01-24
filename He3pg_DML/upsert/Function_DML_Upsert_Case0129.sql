-- @owner: huangwei
-- @testpoint: upsert子查询多表关联查询覆盖，不符合语法要求，合理报错

--创建upeset及子查询表，插入数据
DROP TABLE IF EXISTS t_dml_upsert_sub0129_01;
CREATE TABLE t_dml_upsert_sub0129_01 (b INT, c TEXT);
INSERT INTO t_dml_upsert_sub0129_01 (b, c)
SELECT generate_series(1, 10), 'c-' || generate_series(1, 10);

INSERT INTO t_dml_upsert_sub0129_01 (b, c)
SELECT generate_series(11, 20), 'c-' || generate_series(11, 20);

DROP TABLE IF EXISTS t_dml_upsert_sub0129_02;
CREATE TABLE t_dml_upsert_sub0129_02 (b INT, d TEXT);
INSERT INTO t_dml_upsert_sub0129_02 (b, d)
SELECT generate_series(1, 10), 'd-' || generate_series(1, 10);

-- 创建 upsert 表，主键场景
DROP TABLE IF EXISTS t_dml_upsert0129;
CREATE TABLE t_dml_upsert0129 (
                                  a INT PRIMARY KEY,
                                  b TEXT,
                                  c TEXT,
                                  d TEXT
);

INSERT INTO t_dml_upsert0129 VALUES (1, '1', '1', '1'), (2, '2', '2', '2'), (3, '3', '3', '3'), (4, '4', '4', '4');

ANALYZE t_dml_upsert_sub0129_01;
ANALYZE t_dml_upsert_sub0129_02;
ANALYZE t_dml_upsert0129;

SELECT * FROM t_dml_upsert0129;

-- JOIN; multi-set/single-set 均支持
EXPLAIN (COSTS OFF, VERBOSE) SELECT tb1.c, tb2.d
                             FROM t_dml_upsert_sub0129_01 tb1
                                      JOIN t_dml_upsert_sub0129_02 tb2 ON tb1.b = tb2.b
                             WHERE tb1.b = 2;

INSERT INTO t_dml_upsert0129 (a, b, c, d)
VALUES (2, '2', '3', 'd3')
    ON CONFLICT (a) DO UPDATE
                           SET (c, d) = (
                           SELECT tb1.c, tb2.d
                           FROM t_dml_upsert_sub0129_01 tb1
                           JOIN t_dml_upsert_sub0129_02 tb2 ON tb1.b = tb2.b
                           WHERE tb1.b = 2
                           );

SELECT * FROM t_dml_upsert0129;

-- RIGHT JOIN; multi-set/single-set 均支持
EXPLAIN (COSTS OFF, VERBOSE) SELECT tb1.c, tb2.d
                             FROM t_dml_upsert_sub0129_01 tb1
                                      RIGHT JOIN t_dml_upsert_sub0129_02 tb2 ON tb1.b = tb2.b
                             WHERE tb1.b = 3;

INSERT INTO t_dml_upsert0129 (a, b, c, d)
VALUES (3, '2', '3', 'd3')
    ON CONFLICT (a) DO UPDATE
                           SET (c, d) = (
                           SELECT tb1.c, tb2.d
                           FROM t_dml_upsert_sub0129_01 tb1
                           RIGHT JOIN t_dml_upsert_sub0129_02 tb2 ON tb1.b = tb2.b
                           WHERE tb1.b = 3
                           );

SELECT * FROM t_dml_upsert0129;

-- LEFT JOIN; multi-set/single-set 均支持
EXPLAIN (COSTS OFF, VERBOSE) SELECT tb1.c, tb2.d
                             FROM t_dml_upsert_sub0129_01 tb1
                                      LEFT JOIN t_dml_upsert_sub0129_02 tb2 ON tb1.b = tb2.b
                             WHERE tb1.b = 13;

INSERT INTO t_dml_upsert0129 (a, b, c, d)
VALUES (3, '2', '3', 'd3')
    ON CONFLICT (a) DO UPDATE
                           SET (c, d) = (
                           SELECT tb1.c, tb2.d
                           FROM t_dml_upsert_sub0129_01 tb1
                           LEFT JOIN t_dml_upsert_sub0129_02 tb2 ON tb1.b = tb2.b
                           WHERE tb1.b = 13
                           );

SELECT * FROM t_dml_upsert0129;

-- CTE with 子句 多表关联查询
EXPLAIN (COSTS OFF, VERBOSE) WITH tmptb(a, c, d) AS (
    SELECT *
    FROM t_dml_upsert_sub0129_01 tb1
    JOIN t_dml_upsert_sub0129_02 tb2 ON tb1.b = tb2.b
)
SELECT c
FROM tmptb
WHERE a = 4;

INSERT INTO t_dml_upsert0129 (a, b, c, d)
VALUES (4, '4', '4', 'd4')
    ON CONFLICT (a) DO UPDATE
                           SET c = (
                           WITH tmptb(a, c, d) AS (
                           SELECT *
                           FROM t_dml_upsert_sub0129_01 tb1
                           JOIN t_dml_upsert_sub0129_02 tb2 ON tb1.b = tb2.b
                           )
                           SELECT c
                           FROM tmptb
                           WHERE a = 4
                           );

SELECT * FROM t_dml_upsert0129;

-- EXCEPT 多表关联查询
EXPLAIN (COSTS OFF, VERBOSE) SELECT c
                             FROM t_dml_upsert_sub0129_01
                             WHERE b = (
                                 SELECT b
                                 FROM t_dml_upsert_sub0129_01
                                     EXCEPT
                                 SELECT b
                                 FROM t_dml_upsert_sub0129_02
                                 ORDER BY b
                                 LIMIT 1
                                 );

INSERT INTO t_dml_upsert0129 (a, b, c, d)
VALUES (3, '3', '3', 'd3')
    ON CONFLICT (a) DO UPDATE
                           SET c = (
                           SELECT c
                           FROM t_dml_upsert_sub0129_01
                           WHERE b = (
                           SELECT b
                           FROM t_dml_upsert_sub0129_01
                           EXCEPT
                           SELECT b
                           FROM t_dml_upsert_sub0129_02
                           ORDER BY b
                           LIMIT 1
                           )
                           );

SELECT * FROM t_dml_upsert0129;

-- 测试数据清理
DROP TABLE IF EXISTS t_dml_upsert0129;
DROP TABLE IF EXISTS t_dml_upsert_sub0129_01;
DROP TABLE IF EXISTS t_dml_upsert_sub0129_02;

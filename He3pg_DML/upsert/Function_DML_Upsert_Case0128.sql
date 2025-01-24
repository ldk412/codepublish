-- @owner: huangwei
-- @testpoint: upsert子查询excluded引用语法覆盖，不符合语法要求，合理报错

--创建upeset及子查询表，插入数据
DROP TABLE IF EXISTS t_dml_upsert_sub0128;
CREATE TABLE t_dml_upsert_sub0128 (a INT, b INT PRIMARY KEY, c TEXT);
INSERT INTO t_dml_upsert_sub0128 (a, b, c)
SELECT generate_series(1, 10), generate_series(1, 10), 'c-' || generate_series(1, 10);

INSERT INTO t_dml_upsert_sub0128 (a, b, c)
SELECT generate_series(1, 10), generate_series(11, 20), 'c-' || generate_series(1, 10);

INSERT INTO t_dml_upsert_sub0128 (a, b, c)
SELECT NULL, generate_series(21, 30), 'c-' || generate_series(1, 10);

-- 创建 upsert 表，组合主键场景
DROP TABLE IF EXISTS t_dml_upsert0128;
CREATE TABLE t_dml_upsert0128 (
                                  a INT,
                                  b TEXT,
                                  c INT NOT NULL,
                                  d TEXT,
                                  PRIMARY KEY (a, b)
);

INSERT INTO t_dml_upsert0128 VALUES (1, '1', 1, 'd1'), (2, '2', 2, 'd2'), (3, '3', 3, 'd3'), (4, '4', 4, 'd4');

SELECT * FROM t_dml_upsert0128;

ANALYZE t_dml_upsert_sub0128;
ANALYZE t_dml_upsert0128;

-- distinct，muilt-set/single-set均支持
EXPLAIN (COSTS OFF, VERBOSE) SELECT DISTINCT (c), a FROM t_dml_upsert_sub0128 WHERE a = 4;
EXPLAIN (COSTS OFF, VERBOSE) INSERT INTO t_dml_upsert0128 VALUES (1, '1', 3, 'd3')
ON CONFLICT (a, b) DO UPDATE SET (d, c) = (SELECT DISTINCT (c), a FROM t_dml_upsert_sub0128 WHERE a = 4);
INSERT INTO t_dml_upsert0128 VALUES (1, '1', 3, 'd3')
    ON CONFLICT (a, b) DO UPDATE SET (d, c) = (SELECT DISTINCT (c), a FROM t_dml_upsert_sub0128 WHERE a = excluded.a * 4);
SELECT * FROM t_dml_upsert0128;

-- limit, muilt-set不支持，报错；single-set支持
EXPLAIN (COSTS OFF, VERBOSE) SELECT c FROM t_dml_upsert_sub0128 WHERE a > 4 LIMIT 1;
EXPLAIN (COSTS OFF, VERBOSE) INSERT INTO t_dml_upsert0128 VALUES (1, '1', 3, 'd3')
ON CONFLICT (a, b) DO UPDATE SET d = (SELECT c FROM t_dml_upsert_sub0128 WHERE a > excluded.c + 1 LIMIT 1);
INSERT INTO t_dml_upsert0128 VALUES (1, '1', 3, 'd3')
    ON CONFLICT (a, b) DO UPDATE SET d = (SELECT c FROM t_dml_upsert_sub0128 WHERE a > excluded.c + 1 LIMIT 1);
SELECT * FROM t_dml_upsert0128;

-- offset, muilt-set不支持，报错；single-set支持
EXPLAIN (COSTS OFF, VERBOSE) SELECT c FROM t_dml_upsert_sub0128 WHERE a > 4 LIMIT 1 OFFSET 5;
EXPLAIN (COSTS OFF, VERBOSE) INSERT INTO t_dml_upsert0128 VALUES (1, '1', 3, 'd3')
ON CONFLICT (a, b) DO UPDATE SET d = (SELECT c FROM t_dml_upsert_sub0128 WHERE a > excluded.c + 1 LIMIT 1 OFFSET 5);
INSERT INTO t_dml_upsert0128 VALUES (1, '1', 3, 'd3')
    ON CONFLICT (a, b) DO UPDATE SET d = (SELECT c FROM t_dml_upsert_sub0128 WHERE a > excluded.c + 1 LIMIT 1 OFFSET 5);
SELECT * FROM t_dml_upsert0128;

-- FETCH，muilt-set不支持，报错；single-set支持
EXPLAIN (COSTS OFF, VERBOSE) SELECT c FROM t_dml_upsert_sub0128 WHERE b > 4 OFFSET 2 FETCH NEXT 1 ROW ONLY;
EXPLAIN (COSTS OFF, VERBOSE) INSERT INTO t_dml_upsert0128 VALUES (1, '1', 3, 'd3')
ON CONFLICT (a, b) DO UPDATE SET d = (SELECT c FROM t_dml_upsert_sub0128 WHERE b > excluded.c + 1 OFFSET 2 FETCH NEXT 1 ROW ONLY);
INSERT INTO t_dml_upsert0128 VALUES (1, '1', 3, 'd3')
    ON CONFLICT (a, b) DO UPDATE SET d = (SELECT c FROM t_dml_upsert_sub0128 WHERE b > excluded.c + 1 OFFSET 2 FETCH NEXT 1 ROW ONLY);
SELECT * FROM t_dml_upsert0128;

-- order by，muilt-set不支持，报错;expect:operator does not exist: text * integer
EXPLAIN (COSTS OFF, VERBOSE) SELECT a FROM t_dml_upsert_sub0128 WHERE b = 4 ORDER BY b ASC;
EXPLAIN (COSTS OFF, VERBOSE) INSERT INTO t_dml_upsert0128 VALUES (2, '2', 3, 'd3')
ON CONFLICT (a, b) DO UPDATE SET d = (SELECT a FROM t_dml_upsert_sub0128 WHERE b = excluded.b * 2 ORDER BY b ASC LIMIT 1);
INSERT INTO t_dml_upsert0128 VALUES (2, '2', 3, 'd3')
    ON CONFLICT (a, b) DO UPDATE SET d = (SELECT a FROM t_dml_upsert_sub0128 WHERE b = excluded.b * 2 ORDER BY b ASC LIMIT 1);
SELECT * FROM t_dml_upsert0128;

-- 数据处理
DROP TABLE IF EXISTS t_dml_upsert0128;
DROP TABLE IF EXISTS t_dml_upsert_sub0128;
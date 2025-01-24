-- @owner: huangwei
-- @testpoint: upsert子查询是否支持PBE/BYPASS/SMP验证，不符合语法要求，合理报错

--创建upeset及子查询表，插入数据
DROP TABLE IF EXISTS t_dml_upsert_sub0130_01;
CREATE TABLE t_dml_upsert_sub0130_01 (b INT PRIMARY KEY, c TEXT);
INSERT INTO t_dml_upsert_sub0130_01 (b, c)
SELECT generate_series(1, 100000), 'c-' || generate_series(1, 100000);

INSERT INTO t_dml_upsert_sub0130_01 (b, c)
SELECT generate_series(100001, 200000), 'c-' || generate_series(100001, 200000);

INSERT INTO t_dml_upsert_sub0130_01 (b, c)
SELECT generate_series(200001, 300000), 'c-' || generate_series(200001, 300000);

DROP TABLE IF EXISTS t_dml_upsert_sub0130_02;
CREATE TABLE t_dml_upsert_sub0130_02 (b INT PRIMARY KEY, d TEXT);
INSERT INTO t_dml_upsert_sub0130_02 (b, d)
SELECT generate_series(1, 10000), 'd-' || generate_series(1, 10000);

-- 创建 upsert 表，主键场景
DROP TABLE IF EXISTS t_dml_upsert0130;
CREATE TABLE t_dml_upsert0130 (
                                  a INT PRIMARY KEY,
                                  b TEXT,
                                  c TEXT,
                                  d TEXT
);

INSERT INTO t_dml_upsert0130 VALUES (1, '1', '1', '1'), (2, '2', '2', '2'), (3, '3', '3', '3'), (4, '4', '4', '4');

ANALYZE t_dml_upsert_sub0130_01;
ANALYZE t_dml_upsert_sub0130_02;
ANALYZE t_dml_upsert0130;

SELECT * FROM t_dml_upsert0130;

-- 使用 PREPARE 和 EXECUTE
PREPARE cdselect(int) AS
    SELECT DISTINCT tb1.c, tb2.d
    FROM t_dml_upsert_sub0130_01 tb1, t_dml_upsert_sub0130_02 tb2
    WHERE tb1.b = $1 AND tb1.b = tb2.b
    LIMIT 1;

EXECUTE cdselect(1);

-- 插入数据，使用 PREPARE 的结果
INSERT INTO t_dml_upsert0130 (a, b, c, d)
VALUES (3, '3', '3', '3')
ON CONFLICT (a) DO UPDATE
    SET (c, d) = (SELECT c, d FROM t_dml_upsert_sub0130_01 tb1, t_dml_upsert_sub0130_02 tb2 WHERE tb1.b = 1 AND tb1.b = tb2.b LIMIT 1);

DEALLOCATE cdselect;

-- 单列更新;expect:ERROR: prepared statement "cdselect" already exists
PREPARE cdselect(int) AS
    SELECT DISTINCT tb1.c
    FROM t_dml_upsert_sub0130_01 tb1, t_dml_upsert_sub0130_02 tb2
    WHERE tb1.b = $1 AND tb1.b = tb2.b
    LIMIT 1;

EXECUTE cdselect(1);

INSERT INTO t_dml_upsert0130 (a, b, c, d)
VALUES (3, '3', '3', '3')
ON CONFLICT (a) DO UPDATE
    SET c = (SELECT c FROM t_dml_upsert_sub0130_01 tb1, t_dml_upsert_sub0130_02 tb2 WHERE tb1.b = 1 AND tb1.b = tb2.b LIMIT 1);

DEALLOCATE cdselect;

-- 并行查询配置;expect:unrecognized configuration parameter "query_dop"
SET query_dop = 2;

EXPLAIN (COSTS OFF, VERBOSE) SELECT COUNT(*) FROM t_dml_upsert_sub0130_01;

EXPLAIN (COSTS OFF, VERBOSE)
INSERT INTO t_dml_upsert0130 (a, b, c, d)
VALUES (4, '4', 'test', 'test')
ON CONFLICT (a) DO UPDATE
    SET c = (SELECT COUNT(*) FROM t_dml_upsert_sub0130_01);

INSERT INTO t_dml_upsert0130 (a, b, c, d)
VALUES (4, '4', 'test', 'test')
ON CONFLICT (a) DO UPDATE
    SET c = (SELECT COUNT(*) FROM t_dml_upsert_sub0130_01);

SELECT * FROM t_dml_upsert0130;

-- 测试数据清理
DROP TABLE IF EXISTS t_dml_upsert0130;
DROP TABLE IF EXISTS t_dml_upsert_sub0130_01;
DROP TABLE IF EXISTS t_dml_upsert_sub0130_02;
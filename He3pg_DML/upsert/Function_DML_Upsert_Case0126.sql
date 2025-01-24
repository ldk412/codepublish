-- @owner: huangwei
-- @testpoint: upsert子查询列与目标更新列数据类型及非空约束校验，不符合要求，合理报错

-- 创建子查询表，插入数据
DROP TABLE IF EXISTS t_dml_upsert_sub0126;
CREATE TABLE t_dml_upsert_sub0126 (a INT, b TEXT, c TEXT);
INSERT INTO t_dml_upsert_sub0126 (a, b, c)
SELECT generate_series(1, 10), 'b-' || generate_series(1, 10), 'c-' || generate_series(1, 10);

-- 创建目标表并插入数据
DROP TABLE IF EXISTS t_dml_upsert0126;
CREATE TABLE t_dml_upsert0126 (
                                  a INT PRIMARY KEY,
                                  b INT UNIQUE,
                                  c INT NOT NULL,
                                  d TEXT
);
INSERT INTO t_dml_upsert0126 VALUES (1, 1, 1, 'd1'), (2, 2, 2, 'd2'), (3, 3, 3, 'd3'), (4, 4, 4, 'd4');

SELECT * FROM t_dml_upsert0126;

-- 目标列为 int 类型，子查询结果为 text 类型，无法隐式转换为 int 类型，合理报错
-- 使用 CAST 将子查询结果显式转换为 INT 类型
INSERT INTO t_dml_upsert0126 (a, b, c)
VALUES (1, 5, 3)
ON CONFLICT (a)
    DO UPDATE SET c = (SELECT CAST(c AS INT) FROM t_dml_upsert_sub0126 WHERE a = EXCLUDED.a);

-- 目标列为 int 类型，子查询结果为 text 类型，可以隐式转换为 int 类型
-- 使用 CAST 将子查询结果显式转换为 INT 类型
--invalid input syntax for type integer: "b-6"
INSERT INTO t_dml_upsert0126 (a, b, c)
VALUES (2, 5, 0)
ON CONFLICT (a)
    DO UPDATE SET c = (SELECT CAST(b AS INT) FROM t_dml_upsert_sub0126 WHERE a = EXCLUDED.a * 3);

SELECT * FROM t_dml_upsert0126;

-- 目标列为 text 类型，子查询结果为 text 类型，insert 成功
INSERT INTO t_dml_upsert0126 (a, b, c, d)
VALUES (3, 2, 1, 'new_d')
ON CONFLICT (a)
    DO UPDATE SET d = (SELECT c FROM t_dml_upsert_sub0126 WHERE a = EXCLUDED.a * 3);

SELECT * FROM t_dml_upsert0126;

-- 目标列为 NOT NULL，子查询结果为空，合理报错;expect:ERROR: null value in column "c" of relation "t_dml_upsert0126" violates not-null constraint
INSERT INTO t_dml_upsert0126 (a, b, c)
VALUES (1, 5, 1)
ON CONFLICT (a)
    DO UPDATE SET c = (SELECT CAST(c AS INT) FROM t_dml_upsert_sub0126 WHERE a > 10);

-- 目标列为 UNIQUE，子查询结果与存量数据重复，合理报错;expect:ERROR: invalid input syntax for type integer: "b-2"
INSERT INTO t_dml_upsert0126 (a, b, c)
VALUES (1, 5, 1)
ON CONFLICT (a)
    DO UPDATE SET b = (SELECT CAST(b AS INT) FROM t_dml_upsert_sub0126 WHERE a = 2);

-- 清理测试数据
DROP TABLE IF EXISTS t_dml_upsert0126;
DROP TABLE IF EXISTS t_dml_upsert_sub0126;
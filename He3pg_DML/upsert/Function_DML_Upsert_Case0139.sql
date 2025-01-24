-- @owner: huangwei
-- @testpoint: range分区表基于分区唯一索引进行upsert数据

--step01:创建表 expect:成功
DROP TABLE IF EXISTS t_dml_upsert_0139;
CREATE TABLE t_dml_upsert_0139 (
                                   a INT,
                                   b INT
) PARTITION BY RANGE (a);

-- 创建分区
CREATE TABLE t_dml_upsert_0139_p1 PARTITION OF t_dml_upsert_0139 FOR VALUES FROM (MINVALUE) TO (10);
CREATE TABLE t_dml_upsert_0139_p2 PARTITION OF t_dml_upsert_0139 FOR VALUES FROM (10) TO (MAXVALUE);

-- step02: 在 a 列创建唯一索引 expect:成功
CREATE UNIQUE INDEX t_unique_key ON t_dml_upsert_0139 (a);

-- step03: upsert 数据, 查询表 expect:成功
-- 注意：PostgreSQL 不支持 `ON CONFLICT (product_no)`，因为 `product_no` 并不是表中的字段。
-- 使用 `ON CONFLICT (a)` 来指定冲突的字段。
INSERT INTO t_dml_upsert_0139 VALUES (1, 1)
    ON CONFLICT (a) DO UPDATE SET b = EXCLUDED.b;

-- 查询表数据
SELECT * FROM t_dml_upsert_0139;

-- step04: 清理环境 expect:成功
DROP TABLE t_dml_upsert_0139 CASCADE;
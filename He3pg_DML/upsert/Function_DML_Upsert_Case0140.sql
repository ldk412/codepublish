-- @owner: huangwei
-- @testpoint: list分区表基于分区唯一索引进行upsert数据

--step01:创建表 expect:成功
DROP TABLE IF EXISTS t_dml_upsert_0140;
CREATE TABLE t_dml_upsert_0140 (
                                   col1 INT,
                                   col2 INT
) PARTITION BY LIST (col1);

-- 创建分区
CREATE TABLE t_dml_upsert_0140_p1 PARTITION OF t_dml_upsert_0140 FOR VALUES IN (2000);
CREATE TABLE t_dml_upsert_0140_p2 PARTITION OF t_dml_upsert_0140 FOR VALUES IN (3000);
CREATE TABLE t_dml_upsert_0140_p3 PARTITION OF t_dml_upsert_0140 FOR VALUES IN (4000);
CREATE TABLE t_dml_upsert_0140_p4 PARTITION OF t_dml_upsert_0140 FOR VALUES IN (5000);

-- step02: 在 col1 列创建唯一索引 expect:成功
CREATE UNIQUE INDEX t_unique_key ON t_dml_upsert_0140 (col1);

-- step03: upsert 数据, 查询表 expect:成功
-- 注意：PostgreSQL 不支持 `ON CONFLICT (product_no)`，因为 `product_no` 并不是表中的字段。
-- 使用 `ON CONFLICT (col1)` 来指定冲突的字段。
INSERT INTO t_dml_upsert_0140 VALUES (2000, 2000)
    ON CONFLICT (col1) DO NOTHING;

-- 查询表数据
SELECT * FROM t_dml_upsert_0140;

-- step04: 清理环境 expect:成功
DROP TABLE t_dml_upsert_0140 CASCADE;

